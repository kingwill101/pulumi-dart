// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability group replica configuration.
class const AgReplicaResponse({
  /// Replica commit mode in availability group.
  final pulumi.Input<String?>? commit,

  /// Replica failover mode in availability group.
  final pulumi.Input<String?>? failover,

  /// Replica readable secondary mode in availability group.
  final pulumi.Input<String?>? readableSecondary,

  /// Replica Role in availability group.
  final pulumi.Input<String?>? role,

  /// Sql VirtualMachine Instance Id.
  final pulumi.Input<String?>? sqlVirtualMachineInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commit': ?commit,
      'failover': ?failover,
      'readableSecondary': ?readableSecondary,
      'role': ?role,
      'sqlVirtualMachineInstanceId': ?sqlVirtualMachineInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      failover: pulumi.decodeOptionalInput(
        map['failover'],
        pulumi.decodeString,
      ),
      readableSecondary: pulumi.decodeOptionalInput(
        map['readableSecondary'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      sqlVirtualMachineInstanceId: pulumi.decodeOptionalInput(
        map['sqlVirtualMachineInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
