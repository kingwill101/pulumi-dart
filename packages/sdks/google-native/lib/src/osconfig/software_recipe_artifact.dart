// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_recipe_artifact_gcs.dart';
import 'software_recipe_artifact_remote.dart';

/// Specifies a resource to be used in the recipe.
class const SoftwareRecipeArtifact({
  /// Defaults to false. When false, recipes are subject to validations based on the artifact type: Remote: A checksum must be specified, and only protocols with transport-layer security are permitted. GCS: An object generation number must be specified.
  final pulumi.Input<bool?>? allowInsecure,

  /// A Google Cloud Storage artifact.
  final pulumi.Input<SoftwareRecipeArtifactGcs?>? gcs,

  /// Id of the artifact, which the installation and update steps of this recipe can reference. Artifacts in a recipe cannot have the same id.
  required final pulumi.Input<String> id,

  /// A generic remote artifact.
  final pulumi.Input<SoftwareRecipeArtifactRemote?>? remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': ?allowInsecure,
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareRecipeArtifactGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'id': id,
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareRecipeArtifactRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        SoftwareRecipeArtifactGcs.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        SoftwareRecipeArtifactRemote.fromMap,
      ),
    );
  }
}
