// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_recipe_artifact_gcs_response.dart';
import 'software_recipe_artifact_remote_response.dart';

/// Specifies a resource to be used in the recipe.
class const SoftwareRecipeArtifactResponse({
  /// Defaults to false. When false, recipes are subject to validations based on the artifact type: Remote: A checksum must be specified, and only protocols with transport-layer security are permitted. GCS: An object generation number must be specified.
  required final pulumi.Input<bool> allowInsecure,

  /// A Google Cloud Storage artifact.
  required final pulumi.Input<SoftwareRecipeArtifactGcsResponse> gcs,

  /// A generic remote artifact.
  required final pulumi.Input<SoftwareRecipeArtifactRemoteResponse> remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': allowInsecure,
      'gcs':
          pulumi.Input.mapInputValue<
            SoftwareRecipeArtifactGcsResponse,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'remote':
          pulumi.Input.mapInputValue<
            SoftwareRecipeArtifactRemoteResponse,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeObjectInput(
        map['gcs'],
        SoftwareRecipeArtifactGcsResponse.fromMap,
      ),
      remote: pulumi.decodeObjectInput(
        map['remote'],
        SoftwareRecipeArtifactRemoteResponse.fromMap,
      ),
    );
  }
}
