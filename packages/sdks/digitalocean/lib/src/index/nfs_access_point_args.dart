// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_access_point_access_policy.dart';

/// {@template pulumi_index_nfs_access_point_nfs_access_point_args_doc}
/// The set of arguments for NfsAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_index_nfs_access_point_nfs_access_point_args_doc}
class const NfsAccessPointArgs({
  /// Access policy configuration for the access point. See Access Policy below.
  required final pulumi.Input<NfsAccessPointAccessPolicy> accessPolicy,

  /// A name for the NFS access point.
  final pulumi.Input<String?>? name,

  /// The export path for the access point.
  required final pulumi.Input<String> path,

  /// The ID of the NFS share.
  required final pulumi.Input<String> shareId,

  /// The ID of the VPC that can access this access point. The VPC must be attached to the NFS share.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicy':
          pulumi.Input.mapInputValue<
            NfsAccessPointAccessPolicy,
            Map<String, dynamic>
          >(accessPolicy, (value) => value.toMap()),
      'name': ?name,
      'path': path,
      'shareId': shareId,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicy: pulumi.decodeObjectInput(
        map['accessPolicy'],
        NfsAccessPointAccessPolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
