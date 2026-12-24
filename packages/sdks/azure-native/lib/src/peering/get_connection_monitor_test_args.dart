// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_connection_monitor_test_args_doc}
/// Arguments for getConnectionMonitorTest.
/// {@endtemplate}
/// {@macro pulumi_peering_get_connection_monitor_test_args_doc}
class const GetConnectionMonitorTestArgs({
  /// The name of the connection monitor test
  required final pulumi.Input<String> connectionMonitorTestName,

  /// The name of the peering service.
  required final pulumi.Input<String> peeringServiceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionMonitorTestName': connectionMonitorTestName,
      'peeringServiceName': peeringServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionMonitorTestName: pulumi.decodeInput(
        map['connectionMonitorTestName'],
        pulumi.decodeString,
      ),
      peeringServiceName: pulumi.decodeInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
