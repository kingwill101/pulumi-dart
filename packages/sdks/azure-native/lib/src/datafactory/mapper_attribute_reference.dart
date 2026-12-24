// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_connection_reference.dart';

/// Attribute reference details for the referred column.
class const MapperAttributeReference({
  /// Name of the table.
  final pulumi.Input<String?>? entity,

  /// The connection reference for the connection.
  final pulumi.Input<MapperConnectionReference?>? entityConnectionReference,

  /// Name of the column.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entity': ?entity,
      'entityConnectionReference':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionReference,
            Map<String, dynamic>
          >(entityConnectionReference, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      entityConnectionReference: pulumi.decodeOptionalObjectInput(
        map['entityConnectionReference'],
        MapperConnectionReference.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
