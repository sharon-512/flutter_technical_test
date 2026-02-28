import 'package:flutter_technical_test/app.dart';
import 'package:flutter_technical_test/core/di/injector.dart';

Future<void> main() async {
  await configureDependencies();
  runCollabApp();
}
