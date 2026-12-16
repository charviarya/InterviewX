import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';
import 'package:printing/printing.dart';

import '../../core/errors/error_text.dart';
import '../../core/export/file_download.dart';
import '../../core/export/report_csv.dart';
import '../../core/export/report_pdf.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../state/profile_state.dart';

/// Download PDF, export CSV and print for a finished report. The documents are
/// built in the browser from the data the server already returned to the owner.
class ExportBar extends ConsumerStatefulWidget {
  final ReportView view;
  const ExportBar({super.key, required this.view});

  @override
  ConsumerState<ExportBar> createState() => _ExportBarState();
}

class _ExportBarState extends ConsumerState<ExportBar> {
  String? _busy;

  String get _baseName {
    final s = widget.view.session;
    final d = (s.completedAt ?? s.startedAt).toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return 'interviewx-report-${s.id}-${d.year}-${two(d.month)}-${two(d.day)}';
  }

  Future<Uint8List> _pdf() async {
    final profile = ref.read(profileProvider).value?.profile;
    final fonts = ReportFonts(
      regular: await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
      bold: await rootBundle.load('assets/fonts/Roboto-Bold.ttf'),
      italic: await rootBundle.load('assets/fonts/Roboto-Italic.ttf'),
    );
    return buildReportPdf(
      widget.view,
      ReportOwner(
        name: profile?.fullName ?? 'InterviewX user',
        email: profile?.email ?? '',
        targetRole: profile?.targetRole,
      ),
      fonts,
    );
  }

  Future<void> _run(String what, Future<void> Function() action) async {
    if (_busy != null) return;
    setState(() => _busy = what);
    try {
      await action();
    } catch (e) {
      _toast('Could not $what. ${friendlyError(e)}');
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _downloadPdf() => _run('create the PDF', () async {
        final ok = downloadBytes('$_baseName.pdf', await _pdf(), 'application/pdf');
        if (!ok) _toast('Downloads are only available in the web app.');
      });

  Future<void> _downloadCsv() => _run('export the CSV', () async {
        // A byte-order mark makes Excel read the file as UTF-8.
        final bytes = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(buildReportCsv(widget.view))]);
        final ok = downloadBytes('$_baseName.csv', bytes, 'text/csv;charset=utf-8');
        if (!ok) _toast('Downloads are only available in the web app.');
      });

  Future<void> _print() => _run('open the print dialog', () async {
        final bytes = await _pdf();
        await Printing.layoutPdf(onLayout: (_) async => bytes, name: _baseName);
      });

  @override
  Widget build(BuildContext context) => Wrap(spacing: Gaps.md, runSpacing: Gaps.sm, children: [
        AppButton(
          label: 'Download PDF',
          icon: Icons.picture_as_pdf_outlined,
          loading: _busy == 'create the PDF',
          onPressed: _busy == null ? _downloadPdf : null,
        ),
        AppButton(
          label: 'Export CSV',
          icon: Icons.table_chart_outlined,
          variant: AppButtonVariant.secondary,
          loading: _busy == 'export the CSV',
          onPressed: _busy == null ? _downloadCsv : null,
        ),
        AppButton(
          label: 'Print',
          icon: Icons.print_outlined,
          variant: AppButtonVariant.secondary,
          loading: _busy == 'open the print dialog',
          onPressed: _busy == null ? _print : null,
        ),
      ]);
}
