// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_nfs_access_point_get_nfs_access_point_args_doc}
/// Arguments for getNfsAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_index_get_nfs_access_point_get_nfs_access_point_args_doc}
class const GetNfsAccessPointArgs({
  /// The ID of the NFS access point. Conflicts with `name`, `shareId`, and `vpcId`.
  final pulumi.Input<String?>? id,

  /// The name of the NFS access point. Must be used with `shareId`. Conflicts with `id`.
  final pulumi.Input<String?>? name,

  /// The ID of the NFS share. Must be used with `name`. Conflicts with `id`.
  final pulumi.Input<String?>? shareId,

  /// When looking up by `name` and `shareId`, optionally filter to the access point attached to this VPC. Conflicts with `id`.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'shareId': ?shareId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
