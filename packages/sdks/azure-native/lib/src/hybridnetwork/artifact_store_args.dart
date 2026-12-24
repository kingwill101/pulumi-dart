// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_store_properties_format.dart';

/// {@template pulumi_hybridnetwork_artifact_store_args_doc}
/// The set of arguments for ArtifactStore.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_artifact_store_args_doc}
class const ArtifactStoreArgs({
  /// The name of the artifact store.
  final pulumi.Input<String?>? artifactStoreName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ArtifactStores properties.
  final pulumi.Input<ArtifactStorePropertiesFormat?>? properties,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStoreName': ?artifactStoreName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ArtifactStorePropertiesFormat,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStoreName: pulumi.decodeOptionalInput(
        map['artifactStoreName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ArtifactStorePropertiesFormat.fromMap,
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
