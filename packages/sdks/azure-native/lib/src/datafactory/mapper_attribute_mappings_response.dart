// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_attribute_mapping_response.dart';

/// Attribute mapping details.
class const MapperAttributeMappingsResponse({
  /// List of attribute mappings.
  final pulumi.Input<List<MapperAttributeMappingResponse>?>? attributeMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperAttributeMappingResponse>,
            List<Map<String, dynamic>>
          >(
            attributeMappings,
            (value) =>
                pulumi.Input.encodeList<
                  MapperAttributeMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeMappings: pulumi.decodeOptionalInput(
        map['attributeMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperAttributeMappingResponse.fromMap,
        ),
      ),
    );
  }
}
