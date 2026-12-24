// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImageId({
  /// The sha256 digest of the image manifest.
  required final pulumi.Input<String> imageDigest,

  /// The tag associated with the image.
  required final pulumi.Input<String> imageTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageDigest': imageDigest, 'imageTag': imageTag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageDigest: pulumi.decodeInput(map['imageDigest'], pulumi.decodeString),
      imageTag: pulumi.decodeInput(map['imageTag'], pulumi.decodeString),
    );
  }
}
