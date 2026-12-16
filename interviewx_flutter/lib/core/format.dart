/// Display helpers shared by screens.
String formatDuration(int seconds) {
  if (seconds <= 0) return '0 min';
  if (seconds < 60) return '<1 min';
  final m = (seconds / 60).round();
  if (m < 60) return '$m min';
  final h = m ~/ 60;
  final rem = m % 60;
  return rem == 0 ? '${h}h' : '${h}h ${rem}m';
}

/// Practice time as hours with one decimal ("0.5 h"), as used on the dashboard.
String formatHours(int seconds) => '${(seconds / 3600).toStringAsFixed(1)} h';

String formatScore(double? score) => score == null ? '-' : score.toStringAsFixed(0);

const _months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];

String formatDate(DateTime d) {
  final l = d.toLocal();
  return '${l.day} ${_months[l.month - 1]} ${l.year}';
}

String formatRelative(DateTime d, {DateTime? now}) {
  final diff = (now ?? DateTime.now()).difference(d);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} h ago';
  if (diff.inDays < 7) return '${diff.inDays} d ago';
  return formatDate(d);
}
