// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_model_source_info_response.dart';

/// Specification for vertex model resources.
class const GoogleCloudDatacatalogV1VertexModelSpecResponse({
  /// URI of the Docker image to be used as the custom container for serving predictions.
  required final pulumi.Input<String> containerImageUri,

  /// User provided version aliases so that a model version can be referenced via alias
  required final pulumi.Input<List<String>> versionAliases,

  /// The description of this version.
  required final pulumi.Input<String> versionDescription,

  /// The version ID of the model.
  required final pulumi.Input<String> versionId,

  /// Source of a Vertex model.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1VertexModelSourceInfoResponse
  >
  vertexModelSourceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImageUri': containerImageUri,
      'versionAliases': versionAliases,
      'versionDescription': versionDescription,
      'versionId': versionId,
      'vertexModelSourceInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1VertexModelSourceInfoResponse,
            Map<String, dynamic>
          >(vertexModelSourceInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImageUri: pulumi.decodeInput(
        map['containerImageUri'],
        pulumi.decodeString,
      ),
      versionAliases: pulumi.decodeInput(
        map['versionAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionDescription: pulumi.decodeInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      vertexModelSourceInfo: pulumi.decodeObjectInput(
        map['vertexModelSourceInfo'],
        GoogleCloudDatacatalogV1VertexModelSourceInfoResponse.fromMap,
      ),
    );
  }
}
