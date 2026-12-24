// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data.dart';

/// {@template pulumi_containerservice_managed_cluster_snapshot_args_doc}
/// The set of arguments for ManagedClusterSnapshot.
/// {@endtemplate}
/// {@macro pulumi_containerservice_managed_cluster_snapshot_args_doc}
class const ManagedClusterSnapshotArgs({
  /// CreationData to be used to specify the source resource ID to create this snapshot.
  final pulumi.Input<CreationData?>? creationData,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  final pulumi.Input<String?>? resourceName,

  /// The type of a snapshot. The default is NodePool.
  final pulumi.Input<dynamic>? snapshotType,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationData':
          ?pulumi.Input.mapOptionalInputValue<
            CreationData,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'snapshotType': ?snapshotType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationData: pulumi.decodeOptionalObjectInput(
        map['creationData'],
        CreationData.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
