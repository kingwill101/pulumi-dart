// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_system_shapes_db_system_shape.dart';

/// Result data returned by getDbSystemShapes.
class const GetDbSystemShapesResult({
  /// A `dbSystemShapes` block as defined below.
  final List<GetDbSystemShapesDbSystemShape>? dbSystemShapes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbSystemShapes': ?switch (dbSystemShapes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDbSystemShapesDbSystemShape,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbSystemShapes: pulumi.decodeOptional(
        map['dbSystemShapes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDbSystemShapesDbSystemShape.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
