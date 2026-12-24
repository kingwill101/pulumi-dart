// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single field mapping of the mapped entity
class const FieldMappingResponse({
  /// the column name to be mapped to the identifier
  final pulumi.Input<String?>? columnName,

  /// the V3 identifier of the entity
  final pulumi.Input<String?>? identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': ?columnName,
      'identifier': ?identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeOptionalInput(
        map['columnName'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
    );
  }
}
