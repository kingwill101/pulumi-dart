// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_logs_api_config.dart';
import 'cache_configuration.dart';
import 'concurrency_configuration.dart';

/// Azure Monitor Workspace Logs specific configurations.
class const AzureMonitorWorkspaceLogsExporter({
  /// API configurations for Azure Monitor workspace exporter.
  required final pulumi.Input<AzureMonitorWorkspaceLogsApiConfig> api,

  /// Cache configurations.
  final pulumi.Input<CacheConfiguration?>? cache,

  /// Concurrency configuration for the exporter.
  final pulumi.Input<ConcurrencyConfiguration?>? concurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api':
          pulumi.Input.mapInputValue<
            AzureMonitorWorkspaceLogsApiConfig,
            Map<String, dynamic>
          >(api, (value) => value.toMap()),
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfiguration,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'concurrency':
          ?pulumi.Input.mapOptionalInputValue<
            ConcurrencyConfiguration,
            Map<String, dynamic>
          >(concurrency, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeObjectInput(
        map['api'],
        AzureMonitorWorkspaceLogsApiConfig.fromMap,
      ),
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        CacheConfiguration.fromMap,
      ),
      concurrency: pulumi.decodeOptionalObjectInput(
        map['concurrency'],
        ConcurrencyConfiguration.fromMap,
      ),
    );
  }
}
