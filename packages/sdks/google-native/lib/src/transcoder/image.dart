// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'normalized_coordinate.dart';

/// Overlaid image.
class const Image({
  /// Target image opacity. Valid values are from `1.0` (solid, default) to `0.0` (transparent), exclusive. Set this to a value greater than `0.0`.
  final pulumi.Input<double?>? alpha,

  /// Normalized image resolution, based on output video resolution. Valid values: `0.0`–`1.0`. To respect the original image aspect ratio, set either `x` or `y` to `0.0`. To use the original image resolution, set both `x` and `y` to `0.0`.
  final pulumi.Input<NormalizedCoordinate?>? resolution,

  /// URI of the image in Cloud Storage. For example, `gs://bucket/inputs/image.png`. Only PNG and JPEG images are supported.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alpha': ?alpha,
      'resolution':
          ?pulumi.Input.mapOptionalInputValue<
            NormalizedCoordinate,
            Map<String, dynamic>
          >(resolution, (value) => value.toMap()),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alpha: pulumi.decodeOptionalInput(map['alpha'], pulumi.decodeNumber),
      resolution: pulumi.decodeOptionalObjectInput(
        map['resolution'],
        NormalizedCoordinate.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
