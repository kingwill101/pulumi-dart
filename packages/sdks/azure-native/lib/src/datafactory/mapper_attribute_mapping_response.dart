// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_attribute_reference_response.dart';

/// Source and target column mapping details.
class const MapperAttributeMappingResponse({
  /// Reference of the source column used in the mapping. It is used for 'Direct' mapping type only.
  final pulumi.Input<MapperAttributeReferenceResponse?>? attributeReference,

  /// List of references for source columns. It is used for 'Derived' and 'Aggregate' type mappings only.
  final pulumi.Input<List<MapperAttributeReferenceResponse>?>?
  attributeReferences,

  /// Expression used for 'Aggregate' and 'Derived' type mapping.
  final pulumi.Input<String?>? expression,

  /// Name of the function used for 'Aggregate' and 'Derived' (except 'Advanced') type mapping.
  final pulumi.Input<String?>? functionName,

  /// Name of the target column.
  final pulumi.Input<String?>? name,

  /// Type of the CDC attribute mapping. Note: 'Advanced' mapping type is also saved as 'Derived'.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeReference':
          ?pulumi.Input.mapOptionalInputValue<
            MapperAttributeReferenceResponse,
            Map<String, dynamic>
          >(attributeReference, (value) => value.toMap()),
      'attributeReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperAttributeReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            attributeReferences,
            (value) =>
                pulumi.Input.encodeList<
                  MapperAttributeReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expression': ?expression,
      'functionName': ?functionName,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeReference: pulumi.decodeOptionalObjectInput(
        map['attributeReference'],
        MapperAttributeReferenceResponse.fromMap,
      ),
      attributeReferences: pulumi.decodeOptionalInput(
        map['attributeReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperAttributeReferenceResponse.fromMap,
        ),
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
