import 'dart:io';

final class LunchRuntimeConfig {
  const LunchRuntimeConfig({
    required this.projectId,
    required this.region,
    required this.databaseName,
    required this.databaseUser,
    this.provider = 'gcp',
    this.databaseHost = '127.0.0.1',
    this.databasePort = 5432,
    this.databaseSsl = false,
    this.aiProvider = 'vertex',
    this.bedrockModelId = 'amazon.nova-micro-v1:0',
  });

  factory LunchRuntimeConfig.fromEnvironment() {
    return LunchRuntimeConfig(
      projectId: _required('LUNCH_PROJECT_ID'),
      region: _required('LUNCH_REGION'),
      databaseName: _required('LUNCH_DATABASE_NAME'),
      databaseUser: _required('LUNCH_DATABASE_USER'),
      provider: Platform.environment['LUNCH_PROVIDER'] ?? 'gcp',
      databaseHost: Platform.environment['LUNCH_DATABASE_HOST'] ?? '127.0.0.1',
      databasePort:
          int.tryParse(Platform.environment['LUNCH_DATABASE_PORT'] ?? '5432') ??
          5432,
      databaseSsl:
          (Platform.environment['LUNCH_DATABASE_SSL'] ?? 'false') == 'true',
      aiProvider: Platform.environment['LUNCH_AI_PROVIDER'] ?? 'vertex',
      bedrockModelId:
          Platform.environment['LUNCH_BEDROCK_MODEL_ID'] ??
          'amazon.nova-micro-v1:0',
    );
  }

  final String provider;
  final String projectId;
  final String region;
  final String databaseName;
  final String databaseUser;
  final String databaseHost;
  final int databasePort;
  final bool databaseSsl;
  final String aiProvider;
  final String bedrockModelId;
}

String _required(String name) {
  final value = Platform.environment[name];
  if (value == null || value.isEmpty) {
    throw StateError('Missing required environment variable: $name');
  }
  return value;
}
