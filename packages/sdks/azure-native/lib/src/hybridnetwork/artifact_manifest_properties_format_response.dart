// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'manifest_artifact_format_response.dart';

/// Artifact manifest properties.
class const ArtifactManifestPropertiesFormatResponse({
  /// The artifact manifest state.
  required final pulumi.Input<String> artifactManifestState,

  /// The artifacts list.
  final pulumi.Input<List<ManifestArtifactFormatResponse>?>? artifacts,

  /// The provisioning state of the ArtifactManifest resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactManifestState': artifactManifestState,
      'artifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManifestArtifactFormatResponse>,
            List<Map<String, dynamic>>
          >(
            artifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ManifestArtifactFormatResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactManifestState: pulumi.decodeInput(
        map['artifactManifestState'],
        pulumi.decodeString,
      ),
      artifacts: pulumi.decodeOptionalInput(
        map['artifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ManifestArtifactFormatResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
