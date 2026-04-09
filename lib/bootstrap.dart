import 'package:flutter/widgets.dart';

import 'package:flutter_template/src/app/app.dart';
import 'package:flutter_template/src/core/utils/app_logger.dart';

void bootstrap() {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (FlutterErrorDetails details) {
    AppLogger.error(
      '未捕获的 Flutter 异常',
      error: details.exception,
      stackTrace: details.stack,
    );
  };

  runApp(const App());
}
