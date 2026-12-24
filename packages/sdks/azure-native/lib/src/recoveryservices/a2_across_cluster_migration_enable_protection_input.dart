// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A Cross-Cluster Migration enable protection input.
class const A2ACrossClusterMigrationEnableProtectionInput({
  /// The fabric specific object Id of the virtual machine.
  final pulumi.Input<String?>? fabricObjectId,

  /// The class type.
  /// Expected value is 'A2ACrossClusterMigration'.
  required final pulumi.Input<String> instanceType,

  /// The recovery container Id.
  final pulumi.Input<String?>? recoveryContainerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricObjectId': ?fabricObjectId,
      'instanceType': instanceType,
      'recoveryContainerId': ?recoveryContainerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricObjectId: pulumi.decodeOptionalInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      recoveryContainerId: pulumi.decodeOptionalInput(
        map['recoveryContainerId'],
        pulumi.decodeString,
      ),
    );
  }
}
