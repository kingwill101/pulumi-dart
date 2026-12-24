// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Catalog item thumbnail/detail image.
class const GoogleCloudRecommendationengineV1beta1ImageResponse({
  /// Optional. Height of the image in number of pixels.
  required final pulumi.Input<int> height,

  /// URL of the image with a length limit of 5 KiB.
  required final pulumi.Input<String> uri,

  /// Optional. Width of the image in number of pixels.
  required final pulumi.Input<int> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'height': height, 'uri': uri, 'width': width};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeInput(map['height'], pulumi.decodeInt),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      width: pulumi.decodeInput(map['width'], pulumi.decodeInt),
    );
  }
}
