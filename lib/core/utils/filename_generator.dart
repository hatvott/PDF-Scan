import 'date_formatter.dart';

abstract final class FilenameGenerator {
  static String forScan([DateTime? dt]) =>
      'Scan_${DateFormatter.toFilenameSafe(dt ?? DateTime.now())}.pdf';
}
