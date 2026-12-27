import 'dart:convert';

import 'package:googleapis_auth/auth_io.dart';

/// Gets a short-lived access token for sending FCM messages.
///
/// The service-account JSON is never committed. Pass it at build time:
///   flutter run --dart-define=SERVICE_ACCOUNT_JSON="$(cat service-account.json)"
class GetServerKey {
  static const _serviceAccountJson =
      String.fromEnvironment('SERVICE_ACCOUNT_JSON');

  Future<String> getServerKeyToken() async {
    if (_serviceAccountJson.isEmpty) {
      throw StateError(
          'SERVICE_ACCOUNT_JSON is not set. See README > Getting started.');
    }
    final scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging",
    ];
    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson(jsonDecode(_serviceAccountJson)),
      scopes,
    );
    return client.credentials.accessToken.data;
  }
}
