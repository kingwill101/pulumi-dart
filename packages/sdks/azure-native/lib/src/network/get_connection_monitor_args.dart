// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_connection_monitor_args_doc}
/// Arguments for getConnectionMonitor.
/// {@endtemplate}
/// {@macro pulumi_network_get_connection_monitor_args_doc}
class const GetConnectionMonitorArgs({
  /// The name of the connection monitor.
  required final pulumi.Input<String> connectionMonitorName,

  /// The name of the Network Watcher resource.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the resource group containing Network Watcher.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionMonitorName': connectionMonitorName,
      'networkWatcherName': networkWatcherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionMonitorName: pulumi.decodeInput(
        map['connectionMonitorName'],
        pulumi.decodeString,
      ),
      networkWatcherName: pulumi.decodeInput(
        map['networkWatcherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
