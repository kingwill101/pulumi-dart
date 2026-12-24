// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_connection_reference_response.dart';

/// Attribute reference details for the referred column.
class const MapperAttributeReferenceResponse({
  /// Name of the table.
  final pulumi.Input<String?>? entity,

  /// The connection reference for the connection.
  final pulumi.Input<MapperConnectionReferenceResponse?>?
  entityConnectionReference,

  /// Name of the column.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entity': ?entity,
      'entityConnectionReference':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionReferenceResponse,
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
        MapperConnectionReferenceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
