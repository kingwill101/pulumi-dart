// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_restore_point_collection_args_doc}
/// Arguments for getRestorePointCollection.
/// {@endtemplate}
/// {@macro pulumi_compute_get_restore_point_collection_args_doc}
class const GetRestorePointCollectionArgs({
  /// The expand expression to apply on the operation. If expand=restorePoints, server will return all contained restore points in the restorePointCollection.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the restore point collection.
  required final pulumi.Input<String> restorePointCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'restorePointCollectionName': restorePointCollectionName,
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
    );
  }
}
