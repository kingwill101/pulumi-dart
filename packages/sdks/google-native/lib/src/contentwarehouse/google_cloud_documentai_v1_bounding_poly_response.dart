// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_normalized_vertex_response.dart';
import 'google_cloud_documentai_v1_vertex_response.dart';

/// A bounding polygon for the detected image annotation.
class const GoogleCloudDocumentaiV1BoundingPolyResponse({
  /// The bounding polygon normalized vertices.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1NormalizedVertexResponse>
  >
  normalizedVertices,

  /// The bounding polygon vertices.
  required final pulumi.Input<List<GoogleCloudDocumentaiV1VertexResponse>>
  vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'normalizedVertices':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1NormalizedVertexResponse>,
            List<Map<String, dynamic>>
          >(
            normalizedVertices,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1NormalizedVertexResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vertices':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1VertexResponse>,
            List<Map<String, dynamic>>
          >(
            vertices,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1VertexResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      normalizedVertices: pulumi.decodeInput(
        map['normalizedVertices'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1NormalizedVertexResponse.fromMap,
        ),
      ),
      vertices: pulumi.decodeInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1VertexResponse.fromMap,
        ),
      ),
    );
  }
}
