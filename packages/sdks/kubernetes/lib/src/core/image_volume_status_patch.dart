// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ImageVolumeStatus represents the image-based volume status.
class const ImageVolumeStatusPatch({
  /// ImageRef is the digest of the image used for this volume. It should have a value that's similar to the pod's status.containerStatuses[i].imageID. The ImageRef length should not exceed 256 characters.
  final pulumi.Input<String?>? imageRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageRef': ?imageRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageRef: pulumi.decodeOptionalInput(
        map['imageRef'],
        pulumi.decodeString,
      ),
    );
  }
}
