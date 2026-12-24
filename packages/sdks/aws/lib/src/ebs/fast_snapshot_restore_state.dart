// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fast_snapshot_restore_timeouts.dart';

/// Input properties used for looking up and filtering FastSnapshotRestore resources.
class const FastSnapshotRestoreState({
  /// Availability zone in which to enable fast snapshot restores.
  final pulumi.Input<String?>? availabilityZone,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the snapshot.
  final pulumi.Input<String?>? snapshotId,

  /// State of fast snapshot restores. Valid values are `enabling`, `optimizing`, `enabled`, `disabling`, `disabled`.
  final pulumi.Input<String?>? state,
  final pulumi.Input<FastSnapshotRestoreTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'region': ?region,
      'snapshotId': ?snapshotId,
      'state': ?state,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FastSnapshotRestoreTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FastSnapshotRestoreTimeouts.fromMap,
      ),
    );
  }
}
