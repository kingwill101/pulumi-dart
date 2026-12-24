// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImageId({
  /// Digest of the image manifest.
  final pulumi.Input<String?>? imageDigest,

  /// Tag used for the image.
  final pulumi.Input<String?>? imageTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageDigest': ?imageDigest,
      'imageTag': ?imageTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      imageTag: pulumi.decodeOptionalInput(
        map['imageTag'],
        pulumi.decodeString,
      ),
    );
  }
}
