import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';

/// Mobile configuration, overridable at run time with `--dart-define`:
///
/// - `APPWRITE_ENDPOINT` (default `https://cloud.appwrite.io/v1`)
/// - `APPWRITE_PROJECT_ID` (required; no default)
/// - `TASKBOARD_SERVER_URL` (default `http://127.0.0.1:8080`; on the Android
///   emulator use `http://10.0.2.2:8080`)
AppwriteTaskboardConfig mobileConfig() => const AppwriteTaskboardConfig(
  endpoint: String.fromEnvironment(
    'APPWRITE_ENDPOINT',
    defaultValue: 'https://cloud.appwrite.io/v1',
  ),
  projectId: String.fromEnvironment('APPWRITE_PROJECT_ID'),
  serverBaseUrl: String.fromEnvironment(
    'TASKBOARD_SERVER_URL',
    defaultValue: 'http://127.0.0.1:8080',
  ),
);
