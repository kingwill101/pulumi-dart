// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_normalized_vertex.dart';
import 'google_cloud_documentai_v1_vertex.dart';

/// A bounding polygon for the detected image annotation.
class const GoogleCloudDocumentaiV1BoundingPoly({
  /// The bounding polygon normalized vertices.
  final pulumi.Input<List<GoogleCloudDocumentaiV1NormalizedVertex>?>?
  normalizedVertices,

  /// The bounding polygon vertices.
  final pulumi.Input<List<GoogleCloudDocumentaiV1Vertex>?>? vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'normalizedVertices':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1NormalizedVertex>,
            List<Map<String, dynamic>>
          >(
            normalizedVertices,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1NormalizedVertex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vertices':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1Vertex>,
            List<Map<String, dynamic>>
          >(
            vertices,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1Vertex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      normalizedVertices: pulumi.decodeOptionalInput(
        map['normalizedVertices'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1NormalizedVertex.fromMap,
        ),
      ),
      vertices: pulumi.decodeOptionalInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1Vertex.fromMap,
        ),
      ),
    );
  }
}
