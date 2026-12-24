// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ReplicatingStep contains specific step details.
class const ReplicatingStepResponseVmmigrationV1alpha1({
  /// The source disks replication rate for the last 30 minutes in bytes per second.
  required final pulumi.Input<String> lastThirtyMinutesAverageBytesPerSecond,

  /// The source disks replication rate for the last 2 minutes in bytes per second.
  required final pulumi.Input<String> lastTwoMinutesAverageBytesPerSecond,

  /// Replicated bytes in the step.
  required final pulumi.Input<String> replicatedBytes,

  /// Total bytes to be handled in the step.
  required final pulumi.Input<String> totalBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastThirtyMinutesAverageBytesPerSecond':
          lastThirtyMinutesAverageBytesPerSecond,
      'lastTwoMinutesAverageBytesPerSecond':
          lastTwoMinutesAverageBytesPerSecond,
      'replicatedBytes': replicatedBytes,
      'totalBytes': totalBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastThirtyMinutesAverageBytesPerSecond: pulumi.decodeInput(
        map['lastThirtyMinutesAverageBytesPerSecond'],
        pulumi.decodeString,
      ),
      lastTwoMinutesAverageBytesPerSecond: pulumi.decodeInput(
        map['lastTwoMinutesAverageBytesPerSecond'],
        pulumi.decodeString,
      ),
      replicatedBytes: pulumi.decodeInput(
        map['replicatedBytes'],
        pulumi.decodeString,
      ),
      totalBytes: pulumi.decodeInput(map['totalBytes'], pulumi.decodeString),
    );
  }
}
