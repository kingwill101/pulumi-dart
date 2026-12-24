// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// End previous overlay animation from the video. Without `AnimationEnd`, the overlay object will keep the state of previous animation until the end of the video.
class const AnimationEndResponse({
  /// The time to end overlay object, in seconds. Default: 0
  required final pulumi.Input<String> startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startTimeOffset': startTimeOffset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimeOffset: pulumi.decodeInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
