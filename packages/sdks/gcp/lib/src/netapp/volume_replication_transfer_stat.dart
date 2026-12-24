// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeReplicationTransferStat({
  /// (Output)
  /// The elapsed time since the creation of the snapshot on the source volume that was last replicated
  /// to the destination volume. Lag time represents the difference in age of the destination volume
  /// data in relation to the source volume data.
  final pulumi.Input<String?>? lagDuration,

  /// (Output)
  /// Size of last completed transfer in bytes.
  final pulumi.Input<String?>? lastTransferBytes,

  /// (Output)
  /// Time taken during last completed transfer.
  final pulumi.Input<String?>? lastTransferDuration,

  /// (Output)
  /// Time when last transfer completed. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? lastTransferEndTime,

  /// (Output)
  /// A message describing the cause of the last transfer failure.
  final pulumi.Input<String?>? lastTransferError,

  /// (Output)
  /// Cumulative time taken across all transfers for the replication relationship.
  final pulumi.Input<String?>? totalTransferDuration,

  /// (Output)
  /// Cumulative bytes transferred so far for the replication relationship.
  final pulumi.Input<String?>? transferBytes,

  /// (Output)
  /// Time when progress was updated last. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lagDuration': ?lagDuration,
      'lastTransferBytes': ?lastTransferBytes,
      'lastTransferDuration': ?lastTransferDuration,
      'lastTransferEndTime': ?lastTransferEndTime,
      'lastTransferError': ?lastTransferError,
      'totalTransferDuration': ?totalTransferDuration,
      'transferBytes': ?transferBytes,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lagDuration: pulumi.decodeOptionalInput(
        map['lagDuration'],
        pulumi.decodeString,
      ),
      lastTransferBytes: pulumi.decodeOptionalInput(
        map['lastTransferBytes'],
        pulumi.decodeString,
      ),
      lastTransferDuration: pulumi.decodeOptionalInput(
        map['lastTransferDuration'],
        pulumi.decodeString,
      ),
      lastTransferEndTime: pulumi.decodeOptionalInput(
        map['lastTransferEndTime'],
        pulumi.decodeString,
      ),
      lastTransferError: pulumi.decodeOptionalInput(
        map['lastTransferError'],
        pulumi.decodeString,
      ),
      totalTransferDuration: pulumi.decodeOptionalInput(
        map['totalTransferDuration'],
        pulumi.decodeString,
      ),
      transferBytes: pulumi.decodeOptionalInput(
        map['transferBytes'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
