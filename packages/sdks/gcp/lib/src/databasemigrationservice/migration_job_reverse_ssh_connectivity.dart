// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationJobReverseSshConnectivity({
  /// The name of the virtual machine (Compute Engine) used as the bastion server
  /// for the SSH tunnel.
  final pulumi.Input<String?>? vm,

  /// The IP of the virtual machine (Compute Engine) used as the bastion server
  /// for the SSH tunnel.
  final pulumi.Input<String?>? vmIp,

  /// The forwarding port of the virtual machine (Compute Engine) used as the
  /// bastion server for the SSH tunnel.
  final pulumi.Input<int?>? vmPort,

  /// The name of the VPC to peer with the Cloud SQL private network.
  final pulumi.Input<String?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vm': ?vm,
      'vmIp': ?vmIp,
      'vmPort': ?vmPort,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vm: pulumi.decodeOptionalInput(map['vm'], pulumi.decodeString),
      vmIp: pulumi.decodeOptionalInput(map['vmIp'], pulumi.decodeString),
      vmPort: pulumi.decodeOptionalInput(map['vmPort'], pulumi.decodeInt),
      vpc: pulumi.decodeOptionalInput(map['vpc'], pulumi.decodeString),
    );
  }
}
