// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_mapping_response.dart';

/// Single entity mapping for the alert rule
class const EntityMappingResponse({
  /// The V3 type of the mapped entity
  final pulumi.Input<String?>? entityType,

  /// array of field mappings for the given entity mapping
  final pulumi.Input<List<FieldMappingResponse>?>? fieldMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityType': ?entityType,
      'fieldMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldMappingResponse>,
            List<Map<String, dynamic>>
          >(
            fieldMappings,
            (value) =>
                pulumi.Input.encodeList<
                  FieldMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityType: pulumi.decodeOptionalInput(
        map['entityType'],
        pulumi.decodeString,
      ),
      fieldMappings: pulumi.decodeOptionalInput(
        map['fieldMappings'],
        (value) => pulumi.decodeObjectList(value, FieldMappingResponse.fromMap),
      ),
    );
  }
}
