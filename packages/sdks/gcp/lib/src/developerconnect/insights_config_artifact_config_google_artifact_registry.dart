// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigArtifactConfigGoogleArtifactRegistry({
  /// The name of the artifact registry package.
  required final pulumi.Input<String> artifactRegistryPackage,

  /// The host project of Artifact Registry.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactRegistryPackage': artifactRegistryPackage,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactRegistryPackage: pulumi.decodeInput(
        map['artifactRegistryPackage'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
