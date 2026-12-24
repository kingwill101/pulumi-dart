// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorRegionsOfInterestBoundingBox({
  /// Height of the bounding box as a ratio of the overall image height.
  final pulumi.Input<double?>? height,

  /// Left coordinate of the bounding box as a ratio of overall image width.
  final pulumi.Input<double?>? left,

  /// Top coordinate of the bounding box as a ratio of overall image height.
  final pulumi.Input<double?>? top,

  /// Width of the bounding box as a ratio of the overall image width.
  final pulumi.Input<double?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'height': ?height,
      'left': ?left,
      'top': ?top,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeNumber),
      left: pulumi.decodeOptionalInput(map['left'], pulumi.decodeNumber),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeNumber),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeNumber),
    );
  }
}
