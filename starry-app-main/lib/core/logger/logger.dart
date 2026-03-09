import 'package:logger/logger.dart';
// import 'package:logging/logging.dart';

 final Logger appLogger = Logger(
  printer: PrettyPrinter(
    methodCount: 1, 
    colors: true, 
    printEmojis: true, 
  ),
);
