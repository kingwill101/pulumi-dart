// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_manifest_properties_format.dart';

/// {@template pulumi_hybridnetwork_artifact_manifest_args_doc}
/// The set of arguments for ArtifactManifest.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_artifact_manifest_args_doc}
class const ArtifactManifestArgs({
  /// The name of the artifact manifest.
  final pulumi.Input<String?>? artifactManifestName,

  /// The name of the artifact store.
  required final pulumi.Input<String> artifactStoreName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Artifact manifest properties.
  final pulumi.Input<ArtifactManifestPropertiesFormat?>? properties,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactManifestName': ?artifactManifestName,
      'artifactStoreName': artifactStoreName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ArtifactManifestPropertiesFormat,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactManifestName: pulumi.decodeOptionalInput(
        map['artifactManifestName'],
        pulumi.decodeString,
      ),
      artifactStoreName: pulumi.decodeInput(
        map['artifactStoreName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ArtifactManifestPropertiesFormat.fromMap,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
