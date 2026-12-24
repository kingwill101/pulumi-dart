// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Open Container Initiative (OCI) artifact.
class const ServiceOciArtifactEntryResponse({
  /// The artifact digest.
  final pulumi.Input<String?>? digest,

  /// The artifact name.
  final pulumi.Input<String?>? imageName,

  /// The Azure Container Registry login server.
  final pulumi.Input<String?>? loginServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'imageName': ?imageName,
      'loginServer': ?loginServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      loginServer: pulumi.decodeOptionalInput(
        map['loginServer'],
        pulumi.decodeString,
      ),
    );
  }
}
