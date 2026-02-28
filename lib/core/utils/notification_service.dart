import 'package:flutter_technical_test/core/utils/app_logger.dart';

abstract class LocalNotificationService {
  Future<void> init();
  Future<void> notifyTaskUpdated({required String title, required String body});
}

abstract class PushNotificationGateway {
  Future<void> registerDevice();
  Future<void> sendTaskSignal({required String topic, required String payload});
}

class MockLocalNotificationService implements LocalNotificationService {
  @override
  Future<void> init() async {
    AppLogger.info('Local notifications initialized (mock).');
  }

  @override
  Future<void> notifyTaskUpdated({required String title, required String body}) async {
    AppLogger.info('Local notification -> $title | $body');
  }
}

class MockPushNotificationGateway implements PushNotificationGateway {
  @override
  Future<void> registerDevice() async {
    AppLogger.info('Push registration complete (mock).');
  }

  @override
  Future<void> sendTaskSignal({required String topic, required String payload}) async {
    AppLogger.info('Push signal topic=$topic payload=$payload (mock).');
  }
}
