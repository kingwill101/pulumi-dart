// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_system_shapes_db_system_shape.dart';

/// Result data returned by getDbSystemShapes.
class const GetDbSystemShapesResult({
  final String? availabilityZoneId,

  /// List of shapes and their properties. Information about a hardware system model (shape) that's available for an Exadata infrastructure. The shape determines resources, such as CPU cores, memory, and storage, to allocate to the Exadata infrastructure.
  final List<GetDbSystemShapesDbSystemShape>? dbSystemShapes,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': ?availabilityZoneId,
      'dbSystemShapes': ?switch (dbSystemShapes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDbSystemShapesDbSystemShape,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      dbSystemShapes: pulumi.decodeOptional(
        map['dbSystemShapes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDbSystemShapesDbSystemShape.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
