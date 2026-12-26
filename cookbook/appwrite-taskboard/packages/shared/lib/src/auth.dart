import 'dart:convert';

import 'config.dart';
import 'models.dart';

/// Error thrown by [AuthGateway] implementations and [TaskboardApi].
class AuthException implements Exception {
  AuthException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      'AuthException(statusCode: $statusCode, message: $message)';
}

/// Sign-in operations the web and mobile shells need.
///
/// Each shell implements this with the Appwrite client SDK appropriate to
/// its platform (package:appwrite on web, package:appwrite in Flutter).
/// The shared package stays platform-neutral.
abstract interface class AuthGateway {
  /// Signs in with email/password and returns the current user profile.
  Future<UserProfile> signIn({required String email, required String password});

  /// Creates a short-lived Appwrite JWT for the signed-in session, suitable
  /// for authenticating calls to the taskboard server.
  Future<String> createJwt();

  /// Returns the signed-in user, or null when there is no session.
  Future<UserProfile?> currentUser();

  /// Signs out the current session.
  Future<void> signOut();
}

/// Signature for the HTTP call performed by [TaskboardApi]: given a method,
/// URL, headers, and optional body, return (statusCode, body). Shells adapt
/// package:http to this.
typedef HttpSend = Future<(int, String)> Function(
  String method,
  Uri url,
  Map<String, String> headers,
  String? body,
);

/// Client for the Routed taskboard server API.
///
/// Task operations go through the server (which verifies the Appwrite JWT
/// and acts on the `tasks` table as the caller), so both shells share this
/// one implementation. After [establishSession] exchanges the JWT for a
/// Routed session cookie, calls authenticate with the cookie alone and
/// [jwt] may be null; shells pass it while they have it.
class TaskboardApi {
  TaskboardApi(this.config, {required this.httpSend});

  final AppwriteTaskboardConfig config;
  final HttpSend httpSend;

  /// Exchanges the Appwrite [jwt] for a Routed session
  /// (`POST /api/session`), returning the verified profile. The session
  /// cookie (handled by the platform HTTP client) then authenticates
  /// later calls, including after a page refresh.
  Future<UserProfile> establishSession(String jwt) async {
    final body = await _send('POST', '/api/session', jwt);
    return UserProfile.fromJson(jsonDecode(body) as Map<String, dynamic>);
  }

  /// Ends the Routed session (`DELETE /api/session`), if any.
  Future<void> endSession(String? jwt) async {
    await _send('DELETE', '/api/session', jwt);
  }

  /// Calls `GET /api/me` and returns the verified profile. Authenticates
  /// with [jwt] when given, otherwise with the session cookie.
  Future<UserProfile> me(String? jwt) async {
    final body = await _send('GET', '/api/me', jwt);
    return UserProfile.fromJson(jsonDecode(body) as Map<String, dynamic>);
  }

  /// Lists the signed-in user's tasks, oldest first.
  Future<List<Task>> listTasks(String? jwt) async {
    final body = await _send('GET', '/api/tasks', jwt);
    final json = jsonDecode(body) as Map<String, dynamic>;
    return (json['tasks'] as List<dynamic>)
        .map((t) => Task.fromJson(t as Map<String, dynamic>))
        .toList();
  }

  /// Creates a task and returns the stored row.
  Future<Task> createTask(String? jwt, String title) async {
    final body = await _send(
      'POST',
      '/api/tasks',
      jwt,
      jsonBody: {'title': title},
    );
    return Task.fromJson(jsonDecode(body) as Map<String, dynamic>);
  }

  /// Sets a task's completed flag and returns the updated row.
  Future<Task> setTaskCompleted(
    String? jwt,
    String taskId,
    bool completed,
  ) async {
    final body = await _send(
      'PATCH',
      '/api/tasks/$taskId',
      jwt,
      jsonBody: {'completed': completed},
    );
    return Task.fromJson(jsonDecode(body) as Map<String, dynamic>);
  }

  /// Deletes a task.
  Future<void> deleteTask(String? jwt, String taskId) async {
    await _send('DELETE', '/api/tasks/$taskId', jwt);
  }

  Future<String> _send(
    String method,
    String path,
    String? jwt, {
    Map<String, dynamic>? jsonBody,
  }) async {
    final (statusCode, body) = await httpSend(
      method,
      Uri.parse('${config.serverBaseUrl}$path'),
      {
        if (jwt != null) 'authorization': 'Bearer $jwt',
        'accept': 'application/json',
        if (jsonBody != null) 'content-type': 'application/json',
      },
      jsonBody == null ? null : jsonEncode(jsonBody),
    );
    if (statusCode == 401) {
      throw AuthException('Not authenticated', statusCode: 401);
    }
    if (statusCode < 200 || statusCode >= 300) {
      final snippet = body.length > 200 ? body.substring(0, 200) : body;
      throw AuthException(
        '$method $path failed: $snippet',
        statusCode: statusCode,
      );
    }
    return body;
  }
}
