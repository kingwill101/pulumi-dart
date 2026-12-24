// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'normalized_coordinate.dart';

/// Display static overlay object.
class const AnimationStatic({
  /// The time to start displaying the overlay object, in seconds. Default: 0
  final pulumi.Input<String?>? startTimeOffset,

  /// Normalized coordinates based on output video resolution. Valid values: `0.0`–`1.0`. `xy` is the upper-left coordinate of the overlay object. For example, use the x and y coordinates {0,0} to position the top-left corner of the overlay animation in the top-left corner of the output video.
  final pulumi.Input<NormalizedCoordinate?>? xy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTimeOffset': ?startTimeOffset,
      'xy':
          ?pulumi.Input.mapOptionalInputValue<
            NormalizedCoordinate,
            Map<String, dynamic>
          >(xy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimeOffset: pulumi.decodeOptionalInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
      xy: pulumi.decodeOptionalObjectInput(
        map['xy'],
        NormalizedCoordinate.fromMap,
      ),
    );
  }
}
