import 'package:intl/intl.dart';

String formatPrice(int price) {
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'IDR ',
    decimalDigits: 0,
  );
  return formatter.format(price);
}

String formatDate(String dateString) {
  try {
    final date = DateTime.parse(dateString);
    return DateFormat('d MMM yyyy').format(date);
  } catch (_) {
    return dateString;
  }
}

String formatDateTime(String dateTimeString) {
  try {
    final dateTime = DateTime.parse(dateTimeString);
    return DateFormat('d MMM yyyy, HH:mm').format(dateTime);
  } catch (_) {
    return dateTimeString;
  }
}

int calculateDays(String pickupDate, String dropoffDate) {
  try {
    final pickup = DateTime.parse(pickupDate);
    final dropoff = DateTime.parse(dropoffDate);
    final difference = dropoff.difference(pickup).inDays;
    return difference > 0 ? difference : 1;
  } catch (_) {
    return 1;
  }
}
