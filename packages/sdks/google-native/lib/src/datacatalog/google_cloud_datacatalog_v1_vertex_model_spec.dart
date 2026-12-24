// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_model_source_info.dart';

/// Specification for vertex model resources.
class const GoogleCloudDatacatalogV1VertexModelSpec({
  /// URI of the Docker image to be used as the custom container for serving predictions.
  final pulumi.Input<String?>? containerImageUri,

  /// User provided version aliases so that a model version can be referenced via alias
  final pulumi.Input<List<String>?>? versionAliases,

  /// The description of this version.
  final pulumi.Input<String?>? versionDescription,

  /// The version ID of the model.
  final pulumi.Input<String?>? versionId,

  /// Source of a Vertex model.
  final pulumi.Input<GoogleCloudDatacatalogV1VertexModelSourceInfo?>?
  vertexModelSourceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImageUri': ?containerImageUri,
      'versionAliases': ?versionAliases,
      'versionDescription': ?versionDescription,
      'versionId': ?versionId,
      'vertexModelSourceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1VertexModelSourceInfo,
            Map<String, dynamic>
          >(vertexModelSourceInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImageUri: pulumi.decodeOptionalInput(
        map['containerImageUri'],
        pulumi.decodeString,
      ),
      versionAliases: pulumi.decodeOptionalInput(
        map['versionAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      vertexModelSourceInfo: pulumi.decodeOptionalObjectInput(
        map['vertexModelSourceInfo'],
        GoogleCloudDatacatalogV1VertexModelSourceInfo.fromMap,
      ),
    );
  }
}
