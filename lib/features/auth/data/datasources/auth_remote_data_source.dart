import 'package:flutter_technical_test/core/network/mock_api_service.dart';
import 'package:flutter_technical_test/features/auth/data/models/app_user_model.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._api);

  final MockApiService _api;

  Future<AppUserModel> login({required String email, required String password}) {
    return _api.run(() async {
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Invalid credentials.');
      }

      // Firebase migration notes:
      // 1) Replace this block with FirebaseAuth.instance.signInWithEmailAndPassword.
      // 2) Map firebase user to AppUserModel.
      // 3) Persist id token securely if backend requires it.
      return AppUserModel(
        id: 'user-1',
        email: email,
        displayName: email.split('@').first,
      );
    });
  }

  Future<void> logout() {
    return _api.run(() async {
      // Firebase migration: call FirebaseAuth.instance.signOut();
    });
  }
}
