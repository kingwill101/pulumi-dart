// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'normalized_vertex_response.dart';
import 'vertex_response.dart';

/// A bounding polygon for the detected image annotation.
class const BoundingPolyResponse({
  /// The bounding polygon normalized vertices.
  required final pulumi.Input<List<NormalizedVertexResponse>>
  normalizedVertices,

  /// The bounding polygon vertices.
  required final pulumi.Input<List<VertexResponse>> vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'normalizedVertices':
          pulumi.Input.mapInputValue<
            List<NormalizedVertexResponse>,
            List<Map<String, dynamic>>
          >(
            normalizedVertices,
            (value) =>
                pulumi.Input.encodeList<
                  NormalizedVertexResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vertices':
          pulumi.Input.mapInputValue<
            List<VertexResponse>,
            List<Map<String, dynamic>>
          >(
            vertices,
            (value) =>
                pulumi.Input.encodeList<VertexResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      normalizedVertices: pulumi.decodeInput(
        map['normalizedVertices'],
        (value) =>
            pulumi.decodeObjectList(value, NormalizedVertexResponse.fromMap),
      ),
      vertices: pulumi.decodeInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(value, VertexResponse.fromMap),
      ),
    );
  }
}
