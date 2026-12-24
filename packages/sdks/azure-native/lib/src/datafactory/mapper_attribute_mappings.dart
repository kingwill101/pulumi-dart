// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_attribute_mapping.dart';

/// Attribute mapping details.
class const MapperAttributeMappings({
  /// List of attribute mappings.
  final pulumi.Input<List<MapperAttributeMapping>?>? attributeMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperAttributeMapping>,
            List<Map<String, dynamic>>
          >(
            attributeMappings,
            (value) =>
                pulumi.Input.encodeList<
                  MapperAttributeMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeMappings: pulumi.decodeOptionalInput(
        map['attributeMappings'],
        (value) =>
            pulumi.decodeObjectList(value, MapperAttributeMapping.fromMap),
      ),
    );
  }
}
