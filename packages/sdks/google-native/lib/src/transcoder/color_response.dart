// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Color preprocessing configuration. **Note:** This configuration is not supported.
class const ColorResponse({
  /// Control brightness of the video. Enter a value between -1 and 1, where -1 is minimum brightness and 1 is maximum brightness. 0 is no change. The default is 0.
  required final pulumi.Input<double> brightness,

  /// Control black and white contrast of the video. Enter a value between -1 and 1, where -1 is minimum contrast and 1 is maximum contrast. 0 is no change. The default is 0.
  required final pulumi.Input<double> contrast,

  /// Control color saturation of the video. Enter a value between -1 and 1, where -1 is fully desaturated and 1 is maximum saturation. 0 is no change. The default is 0.
  required final pulumi.Input<double> saturation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brightness': brightness,
      'contrast': contrast,
      'saturation': saturation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brightness: pulumi.decodeInput(map['brightness'], pulumi.decodeNumber),
      contrast: pulumi.decodeInput(map['contrast'], pulumi.decodeNumber),
      saturation: pulumi.decodeInput(map['saturation'], pulumi.decodeNumber),
    );
  }
}
