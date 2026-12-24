// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image artifact profile.
class const ImageArtifactProfileResponse({
  /// Image name.
  final pulumi.Input<String?>? imageName,

  /// Image version.
  final pulumi.Input<String?>? imageVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': ?imageName,
      'imageVersion': ?imageVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      imageVersion: pulumi.decodeOptionalInput(
        map['imageVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
