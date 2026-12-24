// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_logs_exporter_response.dart';
import 'tcp_exporter_response.dart';

/// Exporter Info.
class const ExporterResponse({
  /// Azure Monitor Workspace Logs specific configurations.
  final pulumi.Input<AzureMonitorWorkspaceLogsExporterResponse?>?
  azureMonitorWorkspaceLogs,

  /// The name of exporter.
  required final pulumi.Input<String> name,

  /// TCP based exporter. Used for pipelineGroup exporter.
  final pulumi.Input<TcpExporterResponse?>? tcp,

  /// The type of exporter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorWorkspaceLogsExporterResponse,
            Map<String, dynamic>
          >(azureMonitorWorkspaceLogs, (value) => value.toMap()),
      'name': name,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            TcpExporterResponse,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceLogs: pulumi.decodeOptionalObjectInput(
        map['azureMonitorWorkspaceLogs'],
        AzureMonitorWorkspaceLogsExporterResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        TcpExporterResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
