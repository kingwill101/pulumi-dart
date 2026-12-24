// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Manifest artifact properties.
class const ManifestArtifactFormatResponse({
  /// The artifact name
  final pulumi.Input<String?>? artifactName,

  /// The artifact type.
  final pulumi.Input<String?>? artifactType,

  /// The artifact version.
  final pulumi.Input<String?>? artifactVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': ?artifactName,
      'artifactType': ?artifactType,
      'artifactVersion': ?artifactVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeOptionalInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      artifactType: pulumi.decodeOptionalInput(
        map['artifactType'],
        pulumi.decodeString,
      ),
      artifactVersion: pulumi.decodeOptionalInput(
        map['artifactVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
