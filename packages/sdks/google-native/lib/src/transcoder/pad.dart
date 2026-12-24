// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pad filter configuration for the input video. The padded input video is scaled after padding with black to match the output resolution.
class const Pad({
  /// The number of pixels to add to the bottom. The default is 0.
  final pulumi.Input<int?>? bottomPixels,

  /// The number of pixels to add to the left. The default is 0.
  final pulumi.Input<int?>? leftPixels,

  /// The number of pixels to add to the right. The default is 0.
  final pulumi.Input<int?>? rightPixels,

  /// The number of pixels to add to the top. The default is 0.
  final pulumi.Input<int?>? topPixels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bottomPixels': ?bottomPixels,
      'leftPixels': ?leftPixels,
      'rightPixels': ?rightPixels,
      'topPixels': ?topPixels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bottomPixels: pulumi.decodeOptionalInput(
        map['bottomPixels'],
        pulumi.decodeInt,
      ),
      leftPixels: pulumi.decodeOptionalInput(
        map['leftPixels'],
        pulumi.decodeInt,
      ),
      rightPixels: pulumi.decodeOptionalInput(
        map['rightPixels'],
        pulumi.decodeInt,
      ),
      topPixels: pulumi.decodeOptionalInput(map['topPixels'], pulumi.decodeInt),
    );
  }
}
