// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'normalized_vertex.dart';
import 'vertex.dart';

/// A bounding polygon for the detected image annotation.
class const BoundingPoly({
  /// The bounding polygon normalized vertices.
  final pulumi.Input<List<NormalizedVertex>?>? normalizedVertices,

  /// The bounding polygon vertices.
  final pulumi.Input<List<Vertex>?>? vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'normalizedVertices':
          ?pulumi.Input.mapOptionalInputValue<
            List<NormalizedVertex>,
            List<Map<String, dynamic>>
          >(
            normalizedVertices,
            (value) =>
                pulumi.Input.encodeList<NormalizedVertex, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vertices':
          ?pulumi.Input.mapOptionalInputValue<
            List<Vertex>,
            List<Map<String, dynamic>>
          >(
            vertices,
            (value) => pulumi.Input.encodeList<Vertex, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      normalizedVertices: pulumi.decodeOptionalInput(
        map['normalizedVertices'],
        (value) => pulumi.decodeObjectList(value, NormalizedVertex.fromMap),
      ),
      vertices: pulumi.decodeOptionalInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(value, Vertex.fromMap),
      ),
    );
  }
}
