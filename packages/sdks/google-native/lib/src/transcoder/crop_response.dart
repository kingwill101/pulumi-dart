// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Video cropping configuration for the input video. The cropped input video is scaled to match the output resolution.
class const CropResponse({
  /// The number of pixels to crop from the bottom. The default is 0.
  required final pulumi.Input<int> bottomPixels,

  /// The number of pixels to crop from the left. The default is 0.
  required final pulumi.Input<int> leftPixels,

  /// The number of pixels to crop from the right. The default is 0.
  required final pulumi.Input<int> rightPixels,

  /// The number of pixels to crop from the top. The default is 0.
  required final pulumi.Input<int> topPixels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bottomPixels': bottomPixels,
      'leftPixels': leftPixels,
      'rightPixels': rightPixels,
      'topPixels': topPixels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bottomPixels: pulumi.decodeInput(map['bottomPixels'], pulumi.decodeInt),
      leftPixels: pulumi.decodeInput(map['leftPixels'], pulumi.decodeInt),
      rightPixels: pulumi.decodeInput(map['rightPixels'], pulumi.decodeInt),
      topPixels: pulumi.decodeInput(map['topPixels'], pulumi.decodeInt),
    );
  }
}
