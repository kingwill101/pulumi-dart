// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudVmClusterDataCollectionOptions({
  /// Whether to enable diagnostic events for the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<bool> isDiagnosticsEventsEnabled,

  /// Whether to enable health monitoring for the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<bool> isHealthMonitoringEnabled,

  /// Whether to enable incident logs for the VM cluster. Changing this will create a new resource.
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
