// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_restore_point_args_doc}
/// Arguments for getRestorePoint.
/// {@endtemplate}
/// {@macro pulumi_compute_get_restore_point_args_doc}
class const GetRestorePointArgs({
  /// The expand expression to apply on the operation. 'InstanceView' retrieves information about the run-time state of a restore point.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the restore point collection.
  required final pulumi.Input<String> restorePointCollectionName,

  /// The name of the restore point.
  required final pulumi.Input<String> restorePointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'restorePointCollectionName': restorePointCollectionName,
      'restorePointName': restorePointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorePointCollectionName: pulumi.decodeInput(
        map['restorePointCollectionName'],
        pulumi.decodeString,
      ),
      restorePointName: pulumi.decodeInput(
        map['restorePointName'],
        pulumi.decodeString,
      ),
    );
  }
}
