// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Color preprocessing configuration. **Note:** This configuration is not supported.
class const Color({
  /// Control brightness of the video. Enter a value between -1 and 1, where -1 is minimum brightness and 1 is maximum brightness. 0 is no change. The default is 0.
  final pulumi.Input<double?>? brightness,

  /// Control black and white contrast of the video. Enter a value between -1 and 1, where -1 is minimum contrast and 1 is maximum contrast. 0 is no change. The default is 0.
  final pulumi.Input<double?>? contrast,

  /// Control color saturation of the video. Enter a value between -1 and 1, where -1 is fully desaturated and 1 is maximum saturation. 0 is no change. The default is 0.
  final pulumi.Input<double?>? saturation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brightness': ?brightness,
      'contrast': ?contrast,
      'saturation': ?saturation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brightness: pulumi.decodeOptionalInput(
        map['brightness'],
        pulumi.decodeNumber,
      ),
      contrast: pulumi.decodeOptionalInput(
        map['contrast'],
        pulumi.decodeNumber,
      ),
      saturation: pulumi.decodeOptionalInput(
        map['saturation'],
        pulumi.decodeNumber,
      ),
    );
  }
}
