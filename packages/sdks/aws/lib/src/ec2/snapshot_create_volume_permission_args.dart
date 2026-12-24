// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_snapshot_create_volume_permission_snapshot_create_volume_permission_args_doc}
/// The set of arguments for SnapshotCreateVolumePermission.
/// {@endtemplate}
/// {@macro pulumi_ec2_snapshot_create_volume_permission_snapshot_create_volume_permission_args_doc}
class const SnapshotCreateVolumePermissionArgs({
  /// An AWS Account ID to add create volume permissions. The AWS Account cannot be the snapshot's owner
  required final pulumi.Input<String> accountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A snapshot ID
  required final pulumi.Input<String> snapshotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'region': ?region,
      'snapshotId': snapshotId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
    );
  }
}
