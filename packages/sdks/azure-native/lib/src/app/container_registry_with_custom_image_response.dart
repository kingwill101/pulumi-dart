// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container registry that the final image will be uploaded to.
class const ContainerRegistryWithCustomImageResponse({
  /// Full name that the final image should be uploaded as, including both image name and tag.
  final pulumi.Input<String?>? image,

  /// Login server of the container registry that the final image should be uploaded to. Builder resource needs to have this container registry defined along with an identity to use to access it.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': ?image, 'server': server};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
