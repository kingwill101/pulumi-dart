import 'dart:io';

import 'package:appwrite_taskboard_server/app.dart';
import 'package:routed/routed.dart';

/// Taskboard server entrypoint (local development and Appwrite Sites).
///
/// Configuration (environment):
/// - `APPWRITE_ENDPOINT` (default `https://cloud.appwrite.io/v1`)
/// - `APPWRITE_PROJECT_ID` (required)
/// - `APPWRITE_DATABASE_ID` / `APPWRITE_TABLE_ID` (required; the
///   Pulumi-provisioned `tasks` table — see `pulumi stack output` in
///   `../infra`. On Appwrite Sites these arrive as project variables.)
/// - `APPWRITE_API_KEY` (required; project API key for the server-side
///   TablesDB store. On Appwrite Sites this arrives as a secret site
///   variable.)
/// - `APP_KEY` (recommended; base64 key protecting the session cookie.
///   Stable across restarts/redeploys keeps sessions valid. On Appwrite
///   Sites this arrives as a secret site variable.)
/// - `HOST` (default `127.0.0.1`), `PORT` (default `8080`)
/// - `TASKBOARD_CORS_ORIGINS` (comma-separated; replaces the defaults)
///
/// Named `app.dart` so `dart build cli` produces `bundle/bin/app`,
/// the executable name Appwrite Sites' SSR runtime starts by default.
Future<void> main() async {
  final endpoint =
      Platform.environment['APPWRITE_ENDPOINT'] ??
      'https://cloud.appwrite.io/v1';
  final projectId = Platform.environment['APPWRITE_PROJECT_ID'];
  if (projectId == null || projectId.isEmpty) {
    stderr.writeln('APPWRITE_PROJECT_ID is required');
    exitCode = 64;
    return;
  }
  final databaseId = Platform.environment['APPWRITE_DATABASE_ID'];
  final tableId = Platform.environment['APPWRITE_TABLE_ID'];
  if (databaseId == null ||
      databaseId.isEmpty ||
      tableId == null ||
      tableId.isEmpty) {
    stderr.writeln('APPWRITE_DATABASE_ID and APPWRITE_TABLE_ID are required');
    exitCode = 64;
    return;
  }
  final apiKey = Platform.environment['APPWRITE_API_KEY'];
  if (apiKey == null || apiKey.isEmpty) {
    stderr.writeln('APPWRITE_API_KEY is required');
    exitCode = 64;
    return;
  }
  final host = Platform.environment['HOST'] ?? '127.0.0.1';
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;

  final corsOrigins = Platform.environment['TASKBOARD_CORS_ORIGINS']
      ?.split(',')
      .map((origin) => origin.trim())
      .where((origin) => origin.isNotEmpty)
      .toList(growable: false);
  final engine = createEngine(
    providers: [
      SessionVerifierServiceProvider.appwrite(
        endpoint: endpoint,
        projectId: projectId,
      ),
      AppwriteTaskStoreProvider(
        endpoint: endpoint,
        projectId: projectId,
        apiKey: apiKey,
        databaseId: databaseId,
        tableId: tableId,
      ),
    ],
    corsOrigins: corsOrigins ?? defaultCorsOrigins,
    sessionAppKey: Platform.environment['APP_KEY'],
  );
  await engine.serve(host: host, port: port);
}
