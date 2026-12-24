// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An image resource belonging to a catalog resource.
class const Image({
  /// Image as a UTF-8 encoded base 64 string on image create. This field contains the image URI on image reads.
  final pulumi.Input<String?>? image,

  /// Image ID
  final pulumi.Input<String?>? imageId,

  /// Regional data boundary for an image
  final pulumi.Input<dynamic>? regionalDataBoundary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': ?image,
      'imageId': ?imageId,
      'regionalDataBoundary': ?regionalDataBoundary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      regionalDataBoundary: pulumi.decodeOptionalInput(
        map['regionalDataBoundary'],
        (value) => value,
      ),
    );
  }
}
