// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_nfs_nfs_args_doc}
/// The set of arguments for Nfs.
/// {@endtemplate}
/// {@macro pulumi_index_nfs_nfs_args_doc}
class const NfsArgs({
  /// A name for the NFS share. Must be lowercase and composed only of numbers, letters, and "-", up to a limit of 64 characters. The name must begin with a letter.
  final pulumi.Input<String?>? name,

  /// The performance tier for the NFS share. Can be `standard` or `high`. Defaults to `high`. Changing this will cause the performance tier to be switched.
  /// &gt; **Note:** You cannot downgrade the performance tier from `high` to `standard` after creation. Upgrades from `standard` to `high` are allowed.
  final pulumi.Input<String?>? performanceTier,

  /// The region where the NFS share will be created.
  required final pulumi.Input<String> region,

  /// The size of the NFS share in GiB. Minimum size is 50 GiB.
  required final pulumi.Input<int> size,
  final pulumi.Input<List<String>?>? tags,

  /// The ID of the VPC where the NFS share will be created.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'performanceTier': ?performanceTier,
      'region': region,
      'size': size,
      'tags': ?tags,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      performanceTier: pulumi.decodeOptionalInput(
        map['performanceTier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
