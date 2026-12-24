// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_mapping.dart';

/// Single entity mapping for the alert rule
class const EntityMapping({
  /// The V3 type of the mapped entity
  final pulumi.Input<dynamic>? entityType,

  /// array of field mappings for the given entity mapping
  final pulumi.Input<List<FieldMapping>?>? fieldMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityType': ?entityType,
      'fieldMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldMapping>,
            List<Map<String, dynamic>>
          >(
            fieldMappings,
            (value) =>
                pulumi.Input.encodeList<FieldMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityType: pulumi.decodeOptionalInput(
        map['entityType'],
        (value) => value,
      ),
      fieldMappings: pulumi.decodeOptionalInput(
        map['fieldMappings'],
        (value) => pulumi.decodeObjectList(value, FieldMapping.fromMap),
      ),
    );
  }
}
