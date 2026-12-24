// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vertex_response.dart';

/// A bounding polygon for the detected image annotation.
class const BoundingPolyResponse({
  /// A description of this polygon.
  required final pulumi.Input<String> label,

  /// List of the vertices of this polygon.
  required final pulumi.Input<List<VertexResponse>> vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': label,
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
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      vertices: pulumi.decodeInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(value, VertexResponse.fromMap),
      ),
    );
  }
}
