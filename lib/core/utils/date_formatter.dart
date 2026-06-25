import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static String toFilenameSafe(DateTime dt) =>
      DateFormat('yyyy-MM-dd_HH-mm').format(dt);

  static String toDisplay(DateTime dt) =>
      DateFormat('MMM d, yyyy').format(dt);

  static String toDisplayWithTime(DateTime dt) =>
      DateFormat('MMM d, yyyy · HH:mm').format(dt);
}
