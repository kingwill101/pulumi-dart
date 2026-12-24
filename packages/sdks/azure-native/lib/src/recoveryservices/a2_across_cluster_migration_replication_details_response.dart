// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A provider specific settings.
class const A2ACrossClusterMigrationReplicationDetailsResponse({
  /// The fabric specific object Id of the virtual machine.
  final pulumi.Input<String?>? fabricObjectId,

  /// Gets the Instance type.
  /// Expected value is 'A2ACrossClusterMigration'.
  required final pulumi.Input<String> instanceType,

  /// An id associated with the PE that survives actions like switch protection which change the backing PE/CPE objects internally.The lifecycle id gets carried forward to have a link/continuity in being able to have an Id that denotes the "same" protected item even though other internal Ids/ARM Id might be changing.
  final pulumi.Input<String?>? lifecycleId,

  /// The type of operating system.
  final pulumi.Input<String?>? osType,

  /// Primary fabric location.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// The protection state for the vm.
  final pulumi.Input<String?>? vmProtectionState,

  /// The protection state description for the vm.
  final pulumi.Input<String?>? vmProtectionStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricObjectId': ?fabricObjectId,
      'instanceType': instanceType,
      'lifecycleId': ?lifecycleId,
      'osType': ?osType,
      'primaryFabricLocation': ?primaryFabricLocation,
      'vmProtectionState': ?vmProtectionState,
      'vmProtectionStateDescription': ?vmProtectionStateDescription,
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
      lifecycleId: pulumi.decodeOptionalInput(
        map['lifecycleId'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      vmProtectionState: pulumi.decodeOptionalInput(
        map['vmProtectionState'],
        pulumi.decodeString,
      ),
      vmProtectionStateDescription: pulumi.decodeOptionalInput(
        map['vmProtectionStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
