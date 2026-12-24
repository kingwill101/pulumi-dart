// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LakeHouseArtifactResponse({
  /// [Required] OneLake artifact name
  required final pulumi.Input<String> artifactName,

  /// Enum to determine OneLake artifact type.
  /// Expected value is 'LakeHouse'.
  required final pulumi.Input<String> artifactType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': artifactName,
      'artifactType': artifactType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      artifactType: pulumi.decodeInput(
        map['artifactType'],
        pulumi.decodeString,
      ),
    );
  }
}
