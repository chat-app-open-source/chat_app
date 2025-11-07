import 'package:logger/logger.dart';

import '../../config/app_config.dart';

final logger = Logger(
  printer: PrettyPrinter(printEmojis: false),
  filter: _EnvironmentFilter(),
);

class _EnvironmentFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) => AppConfig.enableLogging;
}

Logger getLogger(String name) => logger;
