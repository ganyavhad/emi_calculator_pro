const String rupee = '\u20B9';

String indianCurrency(double value) {
  final rounded = value.round();
  final sign = rounded < 0 ? '-' : '';
  final digits = rounded.abs().toString();
  if (digits.length <= 3) {
    return '$sign$rupee$digits';
  }
  final lastThree = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);
  final groups = <String>[];
  while (rest.length > 2) {
    groups.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) {
    groups.insert(0, rest);
  }
  return '$sign$rupee${groups.join(',')},$lastThree';
}

String shortCurrency(double value) {
  final absolute = value.abs();
  final sign = value < 0 ? '-' : '';
  if (absolute >= 10000000) {
    return '$sign$rupee${(absolute / 10000000).toStringAsFixed(1)}Cr';
  }
  if (absolute >= 100000) {
    return '$sign$rupee${(absolute / 100000).toStringAsFixed(1)}L';
  }
  if (absolute >= 1000) {
    return '$sign$rupee${(absolute / 1000).toStringAsFixed(1)}K';
  }
  return '$sign$rupee${absolute.round()}';
}

String formatDate(DateTime dateTime) {
  final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
  final minute = dateTime.minute.toString().padLeft(2, '0');
  final suffix = dateTime.hour >= 12 ? 'PM' : 'AM';
  return '${dateTime.day}/${dateTime.month}/${dateTime.year} · $hour:$minute $suffix';
}
