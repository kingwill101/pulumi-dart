// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetCloudVmClusterDataCollectionOption {
  /// Whether diagnostic events are enabled for the VM cluster.
  final pulumi.Input<bool> isDiagnosticsEventsEnabled;
  /// Whether health monitoring is enabled for the VM cluster.
  final pulumi.Input<bool> isHealthMonitoringEnabled;
  /// Whether incident logs are enabled for the VM cluster.
  final pulumi.Input<bool> isIncidentLogsEnabled;

  /// Creates a new [GetCloudVmClusterDataCollectionOption].
  /// [isDiagnosticsEventsEnabled] Whether diagnostic events are enabled for the VM cluster.
  /// [isHealthMonitoringEnabled] Whether health monitoring is enabled for the VM cluster.
  /// [isIncidentLogsEnabled] Whether incident logs are enabled for the VM cluster.
  const GetCloudVmClusterDataCollectionOption({
    required this.isDiagnosticsEventsEnabled,
    required this.isHealthMonitoringEnabled,
    required this.isIncidentLogsEnabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDiagnosticsEventsEnabled': isDiagnosticsEventsEnabled,
      'isHealthMonitoringEnabled': isHealthMonitoringEnabled,
      'isIncidentLogsEnabled': isIncidentLogsEnabled,
    };
  }

  factory GetCloudVmClusterDataCollectionOption.fromMap(Map<String, dynamic> map) {
    return GetCloudVmClusterDataCollectionOption(
      isDiagnosticsEventsEnabled: pulumi.Input.fromValue(map['isDiagnosticsEventsEnabled'] as bool),
      isHealthMonitoringEnabled: pulumi.Input.fromValue(map['isHealthMonitoringEnabled'] as bool),
      isIncidentLogsEnabled: pulumi.Input.fromValue(map['isIncidentLogsEnabled'] as bool),
    );
  }
}
