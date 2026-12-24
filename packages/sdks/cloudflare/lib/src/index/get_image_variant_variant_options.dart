// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVariantVariantOptions({
  /// The fit property describes how the width and height dimensions should be interpreted.
  /// Available values: "scale-down", "contain", "cover", "crop", "pad".
  required final pulumi.Input<String> fit,

  /// Maximum height in image pixels.
  required final pulumi.Input<double> height,

  /// What EXIF data should be preserved in the output image.
  /// Available values: "keep", "copyright", "none".
  required final pulumi.Input<String> metadata,

  /// Maximum width in image pixels.
  required final pulumi.Input<double> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fit': fit,
      'height': height,
      'metadata': metadata,
      'width': width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fit: pulumi.decodeInput(map['fit'], pulumi.decodeString),
      height: pulumi.decodeInput(map['height'], pulumi.decodeNumber),
      metadata: pulumi.decodeInput(map['metadata'], pulumi.decodeString),
      width: pulumi.decodeInput(map['width'], pulumi.decodeNumber),
    );
  }
}
