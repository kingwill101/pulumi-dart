// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_connection_monitor_test_args_doc}
/// The set of arguments for ConnectionMonitorTest.
/// {@endtemplate}
/// {@macro pulumi_peering_connection_monitor_test_args_doc}
class const ConnectionMonitorTestArgs({
  /// The name of the connection monitor test
  final pulumi.Input<String?>? connectionMonitorTestName,

  /// The Connection Monitor test destination
  final pulumi.Input<String?>? destination,

  /// The Connection Monitor test destination port
  final pulumi.Input<int?>? destinationPort,

  /// The name of the peering service.
  required final pulumi.Input<String> peeringServiceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The Connection Monitor test source agent
  final pulumi.Input<String?>? sourceAgent,

  /// The Connection Monitor test frequency in seconds
  final pulumi.Input<int?>? testFrequencyInSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionMonitorTestName': ?connectionMonitorTestName,
      'destination': ?destination,
      'destinationPort': ?destinationPort,
      'peeringServiceName': peeringServiceName,
      'resourceGroupName': resourceGroupName,
      'sourceAgent': ?sourceAgent,
      'testFrequencyInSec': ?testFrequencyInSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionMonitorTestName: pulumi.decodeOptionalInput(
        map['connectionMonitorTestName'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      peeringServiceName: pulumi.decodeInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceAgent: pulumi.decodeOptionalInput(
        map['sourceAgent'],
        pulumi.decodeString,
      ),
      testFrequencyInSec: pulumi.decodeOptionalInput(
        map['testFrequencyInSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
