import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../state/profile_state.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    return profileAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(friendlyError(e))),
      data: (me) => me == null
          ? const SizedBox.shrink()
          : _ProfileForm(key: ValueKey(me.profile.id), me: me),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  final MyProfile me;
  const _ProfileForm({super.key, required this.me});

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _education;
  late final TextEditingController _customRole;
  late final TextEditingController _interest;
  late final TextEditingController _skillName;

  ExperienceLevel? _experience;
  String? _roleChoice; // one of jobRoles, customRoleLabel, or null
  late List<String> _interests;
  late List<SkillInput> _skills;
  Difficulty _newSkillLevel = Difficulty.intermediate;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.me.profile;
    _name = TextEditingController(text: p.fullName);
    _education = TextEditingController(text: p.education ?? '');
    _experience = p.experienceLevel;
    final role = p.targetRole;
    if (role == null) {
      _roleChoice = null;
      _customRole = TextEditingController();
    } else if (jobRoles.contains(role)) {
      _roleChoice = role;
      _customRole = TextEditingController();
    } else {
      _roleChoice = customRoleLabel;
      _customRole = TextEditingController(text: role);
    }
    _interests = List.of(p.careerInterests);
    _skills = [
      for (final s in widget.me.skills) SkillInput(name: s.name, level: s.level)
    ];
    _interest = TextEditingController();
    _skillName = TextEditingController();
  }

  @override
  void dispose() {
    _name.dispose();
    _education.dispose();
    _customRole.dispose();
    _interest.dispose();
    _skillName.dispose();
    super.dispose();
  }

  String? get _targetRole {
    if (_roleChoice == null) return null;
    if (_roleChoice == customRoleLabel) {
      final v = _customRole.text.trim();
      return v.isEmpty ? null : v;
    }
    return _roleChoice;
  }

  void _toast(String message, {bool error = false}) {
    if (!mounted) return;
    final scheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: error ? scheme.errorContainer : null,
    ));
  }

  void _addInterest() {
    final v = _interest.text.trim();
    if (v.isEmpty) return;
    if (_interests.any((e) => e.toLowerCase() == v.toLowerCase())) {
      _interest.clear();
      return;
    }
    if (_interests.length >= 10) {
      _toast('You can add up to 10 interests.', error: true);
      return;
    }
    setState(() => _interests.add(v));
    _interest.clear();
  }

  void _addSkill() {
    final v = _skillName.text.trim();
    if (v.isEmpty) return;
    if (_skills.any((s) => s.name.toLowerCase() == v.toLowerCase())) {
      _skillName.clear();
      return;
    }
    if (_skills.length >= 40) {
      _toast('You can add up to 40 skills.', error: true);
      return;
    }
    setState(() => _skills.add(SkillInput(name: v, level: _newSkillLevel)));
    _skillName.clear();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final notifier = ref.read(profileProvider.notifier);
      await notifier.saveProfile(ProfileUpdateRequest(
        fullName: _name.text.trim(),
        education: _education.text.trim().isEmpty ? null : _education.text.trim(),
        experienceLevel: _experience,
        targetRole: _targetRole,
        careerInterests: _interests,
      ));
      await notifier.saveSkills(_skills);
      _toast('Profile saved.');
    } catch (e) {
      _toast(friendlyError(e), error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickPicture() async {
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (file == null) return;
      final size = await file.length() ?? 0;
      if (size > 2 * 1024 * 1024) {
        _toast('Please choose an image smaller than 2 MB.', error: true);
        return;
      }
      final bytes = await file.readAsBytes();
      await ref.read(profileProvider.notifier).uploadPicture(bytes);
      _toast('Profile picture updated.');
    } catch (e) {
      _toast(friendlyError(e), error: true);
    }
  }

  Future<void> _removePicture() async {
    try {
      await ref.read(profileProvider.notifier).removePicture();
      _toast('Profile picture removed.');
    } catch (e) {
      _toast(friendlyError(e), error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.me.profile;
    final text = Theme.of(context).textTheme;
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Profile', style: text.headlineMedium),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundImage: profile.imageUrl != null
                            ? NetworkImage(profile.imageUrl!)
                            : null,
                        child: profile.imageUrl == null
                            ? Text(
                                profile.fullName.isEmpty
                                    ? '?'
                                    : profile.fullName[0].toUpperCase(),
                                style: text.headlineSmall)
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _pickPicture,
                            icon: const Icon(Icons.upload),
                            label: const Text('Change picture'),
                          ),
                          if (profile.imageUrl != null)
                            TextButton(
                              onPressed: _removePicture,
                              child: const Text('Remove'),
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Full name'),
                    validator: (v) {
                      final t = (v ?? '').trim();
                      if (t.length < 2) return 'Enter at least 2 characters.';
                      if (t.length > 80) return 'Keep it under 80 characters.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: profile.email,
                    enabled: false,
                    decoration: const InputDecoration(
                        labelText: 'Email',
                        helperText: 'Your verified sign-in email.'),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _education,
                    decoration: const InputDecoration(
                        labelText: 'Education',
                        hintText: 'e.g. B.Tech in Computer Science'),
                    validator: (v) => (v ?? '').trim().length > 200
                        ? 'Keep it under 200 characters.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<ExperienceLevel>(
                    initialValue: _experience,
                    decoration:
                        const InputDecoration(labelText: 'Experience level'),
                    items: [
                      for (final e in ExperienceLevel.values)
                        DropdownMenuItem(value: e, child: Text(e.label)),
                    ],
                    onChanged: (v) => setState(() => _experience = v),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _roleChoice,
                    decoration:
                        const InputDecoration(labelText: 'Target job role'),
                    items: [
                      for (final r in [...jobRoles, customRoleLabel])
                        DropdownMenuItem(value: r, child: Text(r)),
                    ],
                    onChanged: (v) => setState(() => _roleChoice = v),
                  ),
                  if (_roleChoice == customRoleLabel) ...[
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _customRole,
                      decoration:
                          const InputDecoration(labelText: 'Custom role'),
                      validator: (v) {
                        final t = (v ?? '').trim();
                        if (t.isEmpty) return 'Enter your target role.';
                        if (t.length > 80) return 'Keep it under 80 characters.';
                        return null;
                      },
                    ),
                  ],
                  const SizedBox(height: 28),
                  Text('Career interests', style: text.titleMedium),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(
                      child: TextField(
                        controller: _interest,
                        maxLength: 40,
                        decoration: const InputDecoration(
                            labelText: 'Add an interest', counterText: ''),
                        onSubmitted: (_) => _addInterest(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: 'Add interest',
                      onPressed: _addInterest,
                      icon: const Icon(Icons.add),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 4, children: [
                    for (final i in _interests)
                      InputChip(
                        label: Text(i),
                        onDeleted: () => setState(() => _interests.remove(i)),
                      ),
                  ]),
                  const SizedBox(height: 28),
                  Text('Technical skills', style: text.titleMedium),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _skillName,
                        maxLength: 40,
                        decoration: const InputDecoration(
                            labelText: 'Add a skill', counterText: ''),
                        onSubmitted: (_) => _addSkill(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<Difficulty>(
                        initialValue: _newSkillLevel,
                        decoration: const InputDecoration(labelText: 'Level'),
                        items: [
                          for (final d in Difficulty.values)
                            DropdownMenuItem(value: d, child: Text(d.label)),
                        ],
                        onChanged: (v) => setState(
                            () => _newSkillLevel = v ?? Difficulty.intermediate),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: 'Add skill',
                      onPressed: _addSkill,
                      icon: const Icon(Icons.add),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 4, children: [
                    for (final s in _skills)
                      InputChip(
                        label: Text('${s.name} · ${s.level.label}'),
                        onDeleted: () => setState(() => _skills.remove(s)),
                      ),
                  ]),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.save_outlined),
                    label: Text(_saving ? 'Saving…' : 'Save changes'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
