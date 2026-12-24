// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Segment settings for `ts`, `fmp4` and `vtt`.
class const SegmentSettingsResponse({
  /// Create an individual segment file. The default is `false`.
  required final pulumi.Input<bool> individualSegments,

  /// Duration of the segments in seconds. The default is `6.0s`. Note that `segmentDuration` must be greater than or equal to [`gopDuration`](#videostream), and `segmentDuration` must be divisible by [`gopDuration`](#videostream).
  required final pulumi.Input<String> segmentDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'individualSegments': individualSegments,
      'segmentDuration': segmentDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      individualSegments: pulumi.decodeInput(
        map['individualSegments'],
        pulumi.decodeBool,
      ),
      segmentDuration: pulumi.decodeInput(
        map['segmentDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
