// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_logs_exporter.dart';
import 'tcp_exporter.dart';

/// Exporter Info.
class const Exporter({
  /// Azure Monitor Workspace Logs specific configurations.
  final pulumi.Input<AzureMonitorWorkspaceLogsExporter?>?
  azureMonitorWorkspaceLogs,

  /// The name of exporter.
  required final pulumi.Input<String> name,

  /// TCP based exporter. Used for pipelineGroup exporter.
  final pulumi.Input<TcpExporter?>? tcp,

  /// The type of exporter.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorWorkspaceLogsExporter,
            Map<String, dynamic>
          >(azureMonitorWorkspaceLogs, (value) => value.toMap()),
      'name': name,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            TcpExporter,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceLogs: pulumi.decodeOptionalObjectInput(
        map['azureMonitorWorkspaceLogs'],
        AzureMonitorWorkspaceLogsExporter.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tcp: pulumi.decodeOptionalObjectInput(map['tcp'], TcpExporter.fromMap),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
