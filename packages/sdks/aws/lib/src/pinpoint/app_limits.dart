// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppLimits({
  /// Maximum number of messages that the campaign can send daily.
  final pulumi.Input<int?>? daily,

  /// Length of time (in seconds) that the campaign can run before it ends and message deliveries stop. This duration begins at the scheduled start time for the campaign. Minimum value is 60.
  final pulumi.Input<int?>? maximumDuration,

  /// Number of messages that the campaign can send per second. Minimum value is 50, and the maximum is 20000.
  final pulumi.Input<int?>? messagesPerSecond,

  /// Maximum total number of messages that the campaign can send.
  final pulumi.Input<int?>? total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daily': ?daily,
      'maximumDuration': ?maximumDuration,
      'messagesPerSecond': ?messagesPerSecond,
      'total': ?total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daily: pulumi.decodeOptionalInput(map['daily'], pulumi.decodeInt),
      maximumDuration: pulumi.decodeOptionalInput(
        map['maximumDuration'],
        pulumi.decodeInt,
      ),
      messagesPerSecond: pulumi.decodeOptionalInput(
        map['messagesPerSecond'],
        pulumi.decodeInt,
      ),
      total: pulumi.decodeOptionalInput(map['total'], pulumi.decodeInt),
    );
  }
}
