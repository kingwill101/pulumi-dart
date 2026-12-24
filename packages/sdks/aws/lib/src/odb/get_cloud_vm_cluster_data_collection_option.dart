// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClusterDataCollectionOption({
  /// Whether diagnostic events are enabled for the VM cluster.
  required final pulumi.Input<bool> isDiagnosticsEventsEnabled,

  /// Whether health monitoring is enabled for the VM cluster.
  required final pulumi.Input<bool> isHealthMonitoringEnabled,

  /// Whether incident logs are enabled for the VM cluster.
  required final pulumi.Input<bool> isIncidentLogsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDiagnosticsEventsEnabled': isDiagnosticsEventsEnabled,
      'isHealthMonitoringEnabled': isHealthMonitoringEnabled,
      'isIncidentLogsEnabled': isIncidentLogsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDiagnosticsEventsEnabled: pulumi.decodeInput(
        map['isDiagnosticsEventsEnabled'],
        pulumi.decodeBool,
      ),
      isHealthMonitoringEnabled: pulumi.decodeInput(
        map['isHealthMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      isIncidentLogsEnabled: pulumi.decodeInput(
        map['isIncidentLogsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
