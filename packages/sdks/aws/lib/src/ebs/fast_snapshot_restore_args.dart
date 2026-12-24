// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fast_snapshot_restore_timeouts.dart';

/// {@template pulumi_ebs_fast_snapshot_restore_fast_snapshot_restore_args_doc}
/// The set of arguments for FastSnapshotRestore.
/// {@endtemplate}
/// {@macro pulumi_ebs_fast_snapshot_restore_fast_snapshot_restore_args_doc}
class const FastSnapshotRestoreArgs({
  /// Availability zone in which to enable fast snapshot restores.
  required final pulumi.Input<String> availabilityZone,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the snapshot.
  required final pulumi.Input<String> snapshotId,
  final pulumi.Input<FastSnapshotRestoreTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'region': ?region,
      'snapshotId': snapshotId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FastSnapshotRestoreTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FastSnapshotRestoreTimeouts.fromMap,
      ),
    );
  }
}
