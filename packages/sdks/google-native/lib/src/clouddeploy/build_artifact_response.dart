// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of an a image to use during Skaffold rendering.
class const BuildArtifactResponse({
  /// Image name in Skaffold configuration.
  required final pulumi.Input<String> image,

  /// Image tag to use. This will generally be the full path to an image, such as "gcr.io/my-project/busybox:1.2.3" or "gcr.io/my-project/busybox@sha256:abc123".
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': image, 'tag': tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
