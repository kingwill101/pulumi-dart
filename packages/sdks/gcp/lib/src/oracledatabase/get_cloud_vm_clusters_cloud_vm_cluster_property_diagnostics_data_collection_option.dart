// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClustersCloudVmClusterPropertyDiagnosticsDataCollectionOption({
  /// Indicates whether diagnostic collection is enabled for the VM cluster
  required final pulumi.Input<bool> diagnosticsEventsEnabled,

  /// Indicates whether health monitoring is enabled for the VM cluster
  required final pulumi.Input<bool> healthMonitoringEnabled,

  /// Indicates whether incident logs and trace collection are enabled for the VM
  /// cluster
  required final pulumi.Input<bool> incidentLogsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticsEventsEnabled': diagnosticsEventsEnabled,
      'healthMonitoringEnabled': healthMonitoringEnabled,
      'incidentLogsEnabled': incidentLogsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticsEventsEnabled: pulumi.decodeInput(
        map['diagnosticsEventsEnabled'],
        pulumi.decodeBool,
      ),
      healthMonitoringEnabled: pulumi.decodeInput(
        map['healthMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      incidentLogsEnabled: pulumi.decodeInput(
        map['incidentLogsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
