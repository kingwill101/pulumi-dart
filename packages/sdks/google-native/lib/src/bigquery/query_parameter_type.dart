// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type_struct_types_item.dart';

class const QueryParameterType({
  /// [Optional] The type of the array's elements, if this is an array.
  final pulumi.Input<QueryParameterType?>? arrayType,

  /// [Optional] The types of the fields of this struct, in order, if this is a struct.
  final pulumi.Input<List<QueryParameterTypeStructTypesItem>?>? structTypes,

  /// [Required] The top level type of this field.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayType':
          ?pulumi.Input.mapOptionalInputValue<
            QueryParameterType,
            Map<String, dynamic>
          >(arrayType, (value) => value.toMap()),
      'structTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueryParameterTypeStructTypesItem>,
            List<Map<String, dynamic>>
          >(
            structTypes,
            (value) =>
                pulumi.Input.encodeList<
                  QueryParameterTypeStructTypesItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayType: pulumi.decodeOptionalObjectInput(
        map['arrayType'],
        QueryParameterType.fromMap,
      ),
      structTypes: pulumi.decodeOptionalInput(
        map['structTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          QueryParameterTypeStructTypesItem.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
