import 'package:flutter_technical_test/core/constants/app_constants.dart';
import 'package:flutter_technical_test/core/utils/app_logger.dart';

class MockApiService {
  const MockApiService();

  Future<T> run<T>(Future<T> Function() operation) async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    try {
      return await operation();
    } catch (error, stackTrace) {
      AppLogger.error('Mock API failure', error, stackTrace);
      rethrow;
    }
  }
}
