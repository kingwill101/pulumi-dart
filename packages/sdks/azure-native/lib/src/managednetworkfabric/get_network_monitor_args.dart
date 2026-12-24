// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_monitor_args_doc}
/// Arguments for getNetworkMonitor.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_monitor_args_doc}
class const GetNetworkMonitorArgs({
  /// Name of the Network Monitor.
  required final pulumi.Input<String> networkMonitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMonitorName': networkMonitorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMonitorName: pulumi.decodeInput(
        map['networkMonitorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
