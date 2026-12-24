// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'normalized_coordinate_response.dart';

/// Display overlay object with fade animation.
class const AnimationFadeResponse({
  /// The time to end the fade animation, in seconds. Default: `start_time_offset` + 1s
  required final pulumi.Input<String> endTimeOffset,

  /// Type of fade animation: `FADE_IN` or `FADE_OUT`.
  required final pulumi.Input<String> fadeType,

  /// The time to start the fade animation, in seconds. Default: 0
  required final pulumi.Input<String> startTimeOffset,

  /// Normalized coordinates based on output video resolution. Valid values: `0.0`–`1.0`. `xy` is the upper-left coordinate of the overlay object. For example, use the x and y coordinates {0,0} to position the top-left corner of the overlay animation in the top-left corner of the output video.
  required final pulumi.Input<NormalizedCoordinateResponse> xy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeOffset': endTimeOffset,
      'fadeType': fadeType,
      'startTimeOffset': startTimeOffset,
      'xy':
          pulumi.Input.mapInputValue<
            NormalizedCoordinateResponse,
            Map<String, dynamic>
          >(xy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeOffset: pulumi.decodeInput(
        map['endTimeOffset'],
        pulumi.decodeString,
      ),
      fadeType: pulumi.decodeInput(map['fadeType'], pulumi.decodeString),
      startTimeOffset: pulumi.decodeInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
      xy: pulumi.decodeObjectInput(
        map['xy'],
        NormalizedCoordinateResponse.fromMap,
      ),
    );
  }
}
