// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_nfs_get_nfs_args_doc}
/// Arguments for getNfs.
/// {@endtemplate}
/// {@macro pulumi_index_get_nfs_get_nfs_args_doc}
class const GetNfsArgs({
  /// The name of the NFS share.
  required final pulumi.Input<String> name,

  /// The region where the NFS share is located.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
