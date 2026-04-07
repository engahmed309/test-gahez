import 'package:intl/intl.dart';

String formatChatTime(String isoString) {
  final date = DateTime.parse(isoString).toLocal();
  final now = DateTime.now();

  final difference = now.difference(date);

  if (difference.inSeconds < 60) {
    return 'الآن';
  } else if (difference.inMinutes < 60) {
    return 'منذ ${difference.inMinutes} دقيقة';
  } else if (difference.inHours < 24) {
    return 'منذ ${difference.inHours} ساعة';
  } else {
    // لو اليوم هو نفسه اليوم الحالي
    if (date.day == now.day &&
        date.month == now.month &&
        date.year == now.year) {
      return DateFormat('hh:mm a', 'ar').format(date); // الوقت فقط
    }

    // لو تاريخ قديم
    return DateFormat('dd MMM yyyy', 'ar').format(date);
  }
}
