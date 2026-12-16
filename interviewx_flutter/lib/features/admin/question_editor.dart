import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../state/admin_state.dart';

/// Create or edit one question bank entry. The server validates the same
/// limits again, so this form is only a convenience.
class QuestionEditor extends ConsumerStatefulWidget {
  final QuestionBank? question;
  const QuestionEditor({super.key, this.question});

  @override
  ConsumerState<QuestionEditor> createState() => _QuestionEditorState();
}

class _QuestionEditorState extends ConsumerState<QuestionEditor> {
  final _form = GlobalKey<FormState>();
  late QuestionCategory _category =
      widget.question?.category ?? QuestionCategory.technical;
  late Difficulty _difficulty = widget.question?.difficulty ?? Difficulty.intermediate;
  late bool _active = widget.question?.isActive ?? true;
  late final _text = TextEditingController(text: widget.question?.text);
  late final _subject = TextEditingController(text: widget.question?.subject);
  late final _topic = TextEditingController(text: widget.question?.topic);
  late final _hint = TextEditingController(text: widget.question?.hint);
  late final _explanation = TextEditingController(text: widget.question?.explanation);
  late final _answer = TextEditingController(text: widget.question?.sampleAnswer);
  late final _tags = TextEditingController(text: widget.question?.tags.join(', '));
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_text, _subject, _topic, _hint, _explanation, _answer, _tags]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _optional(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final old = widget.question;
    final q = QuestionBank(
      id: old?.id,
      category: _category,
      subject: _subject.text.trim(),
      topic: _optional(_topic),
      difficulty: _difficulty,
      text: _text.text.trim(),
      hint: _optional(_hint),
      explanation: _optional(_explanation),
      sampleAnswer: _optional(_answer),
      tags: [
        for (final t in _tags.text.split(','))
          if (t.trim().isNotEmpty) t.trim()
      ],
      isActive: _active,
    );
    try {
      await ref.read(adminRepositoryProvider).saveQuestion(q);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.question == null ? 'Add question' : 'Edit question'),
      content: SizedBox(
        width: 560,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(
                controller: _text,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Question'),
                validator: (v) =>
                    (v ?? '').trim().length < 10 ? 'Write at least 10 characters.' : null,
              ),
              const SizedBox(height: Gaps.md),
              Row(children: [
                Expanded(
                  child: AppDropdown<QuestionCategory>(
                    label: 'Category',
                    value: _category,
                    items: QuestionCategory.values,
                    labelOf: (c) => c.label,
                    onChanged: (c) => setState(() => _category = c ?? _category),
                  ),
                ),
                const SizedBox(width: Gaps.md),
                Expanded(
                  child: AppDropdown<Difficulty>(
                    label: 'Difficulty',
                    value: _difficulty,
                    items: Difficulty.values,
                    labelOf: (d) => d.label,
                    onChanged: (d) => setState(() => _difficulty = d ?? _difficulty),
                  ),
                ),
              ]),
              const SizedBox(height: Gaps.md),
              Row(children: [
                Expanded(
                  child: TextFormField(
                    controller: _subject,
                    decoration: const InputDecoration(labelText: 'Subject'),
                    validator: (v) => (v ?? '').trim().isEmpty ? 'Required.' : null,
                  ),
                ),
                const SizedBox(width: Gaps.md),
                Expanded(
                    child: TextFormField(
                        controller: _topic,
                        decoration: const InputDecoration(labelText: 'Topic (optional)'))),
              ]),
              const SizedBox(height: Gaps.md),
              TextFormField(
                  controller: _hint,
                  decoration: const InputDecoration(labelText: 'Hint (optional)')),
              const SizedBox(height: Gaps.md),
              TextFormField(
                  controller: _explanation,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Explanation (optional)')),
              const SizedBox(height: Gaps.md),
              TextFormField(
                  controller: _answer,
                  minLines: 2,
                  maxLines: 5,
                  decoration: const InputDecoration(labelText: 'Model answer (optional)')),
              const SizedBox(height: Gaps.md),
              TextFormField(
                  controller: _tags,
                  decoration:
                      const InputDecoration(labelText: 'Tags, separated by commas')),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Shown to learners'),
                value: _active,
                onChanged: (v) => setState(() => _active = v),
              ),
              if (_error != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(_error!, style: TextStyle(color: context.colors.error)),
                ),
            ]),
          ),
        ),
      ),
      actions: [
        AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.ghost,
            onPressed: _saving ? null : () => Navigator.pop(context, false)),
        AppButton(label: 'Save', loading: _saving, onPressed: _saving ? null : _save),
      ],
    );
  }
}
