// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Product image. Recommendations AI and Retail Search do not use product images to improve prediction and search results. However, product images can be returned in results, and are shown in prediction or search previews in the console.
class const GoogleCloudRetailV2alphaImageResponse({
  /// Height of the image in number of pixels. This field must be nonnegative. Otherwise, an INVALID_ARGUMENT error is returned.
  required final pulumi.Input<int> height,

  /// URI of the image. This field must be a valid UTF-8 encoded URI with a length limit of 5,000 characters. Otherwise, an INVALID_ARGUMENT error is returned. Google Merchant Center property [image_link](https://support.google.com/merchants/answer/6324350). Schema.org property [Product.image](https://schema.org/image).
  required final pulumi.Input<String> uri,

  /// Width of the image in number of pixels. This field must be nonnegative. Otherwise, an INVALID_ARGUMENT error is returned.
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
