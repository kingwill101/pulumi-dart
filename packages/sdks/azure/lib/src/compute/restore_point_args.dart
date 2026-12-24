// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_restore_point_restore_point_args_doc}
/// The set of arguments for RestorePoint.
/// {@endtemplate}
/// {@macro pulumi_compute_restore_point_restore_point_args_doc}
class const RestorePointArgs({
  /// Whether the Consistency Mode of the Virtual Machine Restore Point is set to `CrashConsistent`. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? crashConsistencyModeEnabled,

  /// A list of disks that will be excluded from the Virtual Machine Restore Point. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? excludedDisks,

  /// Specifies the name of the Virtual Machine Restore Point. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Virtual Machine Restore Point Collection the Virtual Machine Restore Point will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineRestorePointCollectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crashConsistencyModeEnabled': ?crashConsistencyModeEnabled,
      'excludedDisks': ?excludedDisks,
      'name': ?name,
      'virtualMachineRestorePointCollectionId':
          virtualMachineRestorePointCollectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crashConsistencyModeEnabled: pulumi.decodeOptionalInput(
        map['crashConsistencyModeEnabled'],
        pulumi.decodeBool,
      ),
      excludedDisks: pulumi.decodeOptionalInput(
        map['excludedDisks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      virtualMachineRestorePointCollectionId: pulumi.decodeInput(
        map['virtualMachineRestorePointCollectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
