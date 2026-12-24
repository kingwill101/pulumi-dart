// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target scaling by network usage. Only applicable in the App Engine flexible environment.
class const NetworkUtilizationResponseAppengineV1beta({
  /// Target bytes received per second.
  required final pulumi.Input<int> targetReceivedBytesPerSecond,

  /// Target packets received per second.
  required final pulumi.Input<int> targetReceivedPacketsPerSecond,

  /// Target bytes sent per second.
  required final pulumi.Input<int> targetSentBytesPerSecond,

  /// Target packets sent per second.
  required final pulumi.Input<int> targetSentPacketsPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetReceivedBytesPerSecond': targetReceivedBytesPerSecond,
      'targetReceivedPacketsPerSecond': targetReceivedPacketsPerSecond,
      'targetSentBytesPerSecond': targetSentBytesPerSecond,
      'targetSentPacketsPerSecond': targetSentPacketsPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetReceivedBytesPerSecond: pulumi.decodeInput(
        map['targetReceivedBytesPerSecond'],
        pulumi.decodeInt,
      ),
      targetReceivedPacketsPerSecond: pulumi.decodeInput(
        map['targetReceivedPacketsPerSecond'],
        pulumi.decodeInt,
      ),
      targetSentBytesPerSecond: pulumi.decodeInput(
        map['targetSentBytesPerSecond'],
        pulumi.decodeInt,
      ),
      targetSentPacketsPerSecond: pulumi.decodeInput(
        map['targetSentPacketsPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
