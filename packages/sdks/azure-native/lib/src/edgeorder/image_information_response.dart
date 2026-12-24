// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image for the product.
class const ImageInformationResponse({
  /// Type of the image.
  required final pulumi.Input<String> imageType,

  /// Url of the image.
  required final pulumi.Input<String> imageUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageType': imageType, 'imageUrl': imageUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      imageUrl: pulumi.decodeInput(map['imageUrl'], pulumi.decodeString),
    );
  }
}
