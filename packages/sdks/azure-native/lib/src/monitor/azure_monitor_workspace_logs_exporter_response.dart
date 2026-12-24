// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_logs_api_config_response.dart';
import 'cache_configuration_response.dart';
import 'concurrency_configuration_response.dart';

/// Azure Monitor Workspace Logs specific configurations.
class const AzureMonitorWorkspaceLogsExporterResponse({
  /// API configurations for Azure Monitor workspace exporter.
  required final pulumi.Input<AzureMonitorWorkspaceLogsApiConfigResponse> api,

  /// Cache configurations.
  final pulumi.Input<CacheConfigurationResponse?>? cache,

  /// Concurrency configuration for the exporter.
  final pulumi.Input<ConcurrencyConfigurationResponse?>? concurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api':
          pulumi.Input.mapInputValue<
            AzureMonitorWorkspaceLogsApiConfigResponse,
            Map<String, dynamic>
          >(api, (value) => value.toMap()),
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            CacheConfigurationResponse,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'concurrency':
          ?pulumi.Input.mapOptionalInputValue<
            ConcurrencyConfigurationResponse,
            Map<String, dynamic>
          >(concurrency, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeObjectInput(
        map['api'],
        AzureMonitorWorkspaceLogsApiConfigResponse.fromMap,
      ),
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        CacheConfigurationResponse.fromMap,
      ),
      concurrency: pulumi.decodeOptionalObjectInput(
        map['concurrency'],
        ConcurrencyConfigurationResponse.fromMap,
      ),
    );
  }
}
