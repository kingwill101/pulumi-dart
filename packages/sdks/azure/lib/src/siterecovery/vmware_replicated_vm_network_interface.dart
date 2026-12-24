// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareReplicatedVmNetworkInterface({
  /// Whether this `networkInterface` is primary for the replicated VM.
  required final pulumi.Input<bool> isPrimary,

  /// Mac address of the network interface of source VM.
  required final pulumi.Input<String> sourceMacAddress,

  /// Static IP to assign when a failover is done.
  final pulumi.Input<String?>? targetStaticIp,

  /// Name of the subnet to use when a failover is done.
  final pulumi.Input<String?>? targetSubnetName,

  /// Name of the subnet to use when a test failover is done.
  final pulumi.Input<String?>? testSubnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isPrimary': isPrimary,
      'sourceMacAddress': sourceMacAddress,
      'targetStaticIp': ?targetStaticIp,
      'targetSubnetName': ?targetSubnetName,
      'testSubnetName': ?testSubnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPrimary: pulumi.decodeInput(map['isPrimary'], pulumi.decodeBool),
      sourceMacAddress: pulumi.decodeInput(
        map['sourceMacAddress'],
        pulumi.decodeString,
      ),
      targetStaticIp: pulumi.decodeOptionalInput(
        map['targetStaticIp'],
        pulumi.decodeString,
      ),
      targetSubnetName: pulumi.decodeOptionalInput(
        map['targetSubnetName'],
        pulumi.decodeString,
      ),
      testSubnetName: pulumi.decodeOptionalInput(
        map['testSubnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
