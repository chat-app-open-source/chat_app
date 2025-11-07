import 'logger.dart';

/// Recursively finds all null fields in nested maps/lists
void logNullFields(Map<String, dynamic> data,
    {String prefix = 'API Response'}) {
  final nullFields = <String>[];

  void scan(String currentPath, dynamic value) {
    if (value == null) {
      nullFields.add(currentPath);
      return;
    }

    if (value is Map<String, dynamic>) {
      value.forEach((key, child) {
        scan('$currentPath.$key', child);
      });
    } else if (value is List) {
      for (int i = 0; i < value.length; i++) {
        final item = value[i];
        if (item is Map<String, dynamic> || item is List || item == null) {
          scan('$currentPath[$i]', item);
        }
      }
    }
  }

  // Start scanning from root
  data.forEach((key, value) {
    scan(key, value);
  });

  if (nullFields.isNotEmpty) {
    logger.w('Null fields in $prefix: ${nullFields.join(', ')}');
  } else {
    logger.i('No null fields in $prefix');
  }
}
