// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterRestoreToPointInTime({
  /// The date and time to restore from. Value must be a time in Universal Coordinated Time (UTC) format and must be before the latest restorable time for the DB instance. Cannot be specified with `useLatestRestorableTime`.
  final pulumi.Input<String?>? restoreToTime,

  /// The type of restore to be performed. Valid values are `full-copy`, `copy-on-write`.
  final pulumi.Input<String?>? restoreType,

  /// The identifier of the source DB cluster from which to restore. Must match the identifier of an existing DB cluster.
  required final pulumi.Input<String> sourceClusterIdentifier,

  /// A boolean value that indicates whether the DB cluster is restored from the latest backup time. Defaults to `false`. Cannot be specified with `restoreToTime`.
  final pulumi.Input<bool?>? useLatestRestorableTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restoreToTime': ?restoreToTime,
      'restoreType': ?restoreType,
      'sourceClusterIdentifier': sourceClusterIdentifier,
      'useLatestRestorableTime': ?useLatestRestorableTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restoreToTime: pulumi.decodeOptionalInput(
        map['restoreToTime'],
        pulumi.decodeString,
      ),
      restoreType: pulumi.decodeOptionalInput(
        map['restoreType'],
        pulumi.decodeString,
      ),
      sourceClusterIdentifier: pulumi.decodeInput(
        map['sourceClusterIdentifier'],
        pulumi.decodeString,
      ),
      useLatestRestorableTime: pulumi.decodeOptionalInput(
        map['useLatestRestorableTime'],
        pulumi.decodeBool,
      ),
    );
  }
}
