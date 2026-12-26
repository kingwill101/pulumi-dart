import 'dart:convert';

import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:dart_appwrite/dart_appwrite.dart' as aw;
import 'package:http/http.dart' as http;

/// [AuthGateway] backed by the Appwrite Dart SDK (package:dart_appwrite),
/// which is pure Dart and therefore compiles into the Jaspr web bundle
/// (unlike the Flutter-coupled `appwrite` package).
class AppwriteAuthGateway implements AuthGateway {
  AppwriteAuthGateway(this.config) {
    _client = aw.Client().setEndpoint(config.endpoint).setProject(config.projectId);
    _account = aw.Account(_client);
  }

  final AppwriteTaskboardConfig config;
  late final aw.Client _client;
  late final aw.Account _account;

  /// `x-fallback-cookies` value captured at sign-in, presented on later
  /// requests. See [signIn] for why this exists.
  String? _sessionCookies;

  @override
  Future<UserProfile> signIn({required String email, required String password}) async {
    // Session creation goes through a REST call we control rather than the
    // SDK, because dart_appwrite's browser client cannot carry the session
    // afterwards: it sends no credentials cross-origin and implements none
    // of Appwrite's fallback-cookie handling, so the follow-up `GET
    // /account` went out as a guest and failed with
    // `general_unauthorized_scope` (missing ["account"]). The SDK's
    // `setSession(secret)` cannot help either: browser session responses
    // carry an empty `secret`.
    //
    // Appwrite instead returns the session in the `x-fallback-cookies`
    // response header (exposed to CORS), which clients replay as a request
    // header — the same mechanism package:appwrite's browser client uses.
    final response = await http.post(
      Uri.parse('${config.endpoint}/account/sessions/email'),
      headers: {
        'content-type': 'application/json',
        'x-appwrite-project': config.projectId,
      },
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw _appwriteException(response);
    }
    final fallback = response.headers['x-fallback-cookies'];
    if (fallback != null) {
      _sessionCookies = fallback;
      _client.addHeader('X-Fallback-Cookies', fallback);
    }
    final user = await _account.get();
    return UserProfile(id: user.$id, name: user.name, email: user.email);
  }

  @override
  Future<String> createJwt() async {
    // dart_appwrite 32 removed Account.createJWT (only the server-side
    // Users.createJWT remains), so mint the JWT with one REST call,
    // authenticated with the fallback cookies captured at sign-in.
    final response = await http.post(
      Uri.parse('${config.endpoint}/account/jwts'),
      headers: {
        'content-type': 'application/json',
        'x-appwrite-project': config.projectId,
        if (_sessionCookies case final cookies?) 'x-fallback-cookies': cookies,
      },
      body: '{}',
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw _appwriteException(response);
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return json['jwt'] as String;
  }

  @override
  Future<UserProfile?> currentUser() async {
    try {
      final user = await _account.get();
      return UserProfile(id: user.$id, name: user.name, email: user.email);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } finally {
      _sessionCookies = null;
    }
  }

  /// Builds an [aw.AppwriteException] from an unsuccessful Appwrite REST
  /// response, matching what the SDK itself would throw.
  aw.AppwriteException _appwriteException(http.Response response) {
    try {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return aw.AppwriteException(
        json['message'] as String?,
        response.statusCode,
        json['type'] as String?,
        response.body,
      );
    } catch (_) {
      return aw.AppwriteException(response.body, response.statusCode);
    }
  }
}
