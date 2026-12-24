// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vertex.dart';

/// A bounding polygon for the detected image annotation.
class const BoundingPoly({
  /// A description of this polygon.
  final pulumi.Input<String?>? label,

  /// List of the vertices of this polygon.
  final pulumi.Input<List<Vertex>?>? vertices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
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
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      vertices: pulumi.decodeOptionalInput(
        map['vertices'],
        (value) => pulumi.decodeObjectList(value, Vertex.fromMap),
      ),
    );
  }
}
