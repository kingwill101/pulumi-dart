// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPipelineJobRuntimeConfigInputArtifact({
  /// Artifact resource id from MLMD. Which is the last portion of an artifact resource name: `projects/{project}/locations/{location}/metadataStores/default/artifacts/{artifact_id}`. The artifact must be within the same project, location and default metadatastore as the pipeline.
  required final pulumi.Input<String> artifactId,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> artifactKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'artifactKey': artifactKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      artifactKey: pulumi.decodeInput(map['artifactKey'], pulumi.decodeString),
    );
  }
}
