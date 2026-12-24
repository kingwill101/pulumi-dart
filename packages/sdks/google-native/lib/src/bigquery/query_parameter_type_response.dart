// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type_struct_types_item_response.dart';

class const QueryParameterTypeResponse({
  /// [Optional] The type of the array's elements, if this is an array.
  final pulumi.Input<QueryParameterTypeResponse?>? arrayType,

  /// [Optional] The types of the fields of this struct, in order, if this is a struct.
  required final pulumi.Input<List<QueryParameterTypeStructTypesItemResponse>>
  structTypes,

  /// [Required] The top level type of this field.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayType':
          ?pulumi.Input.mapOptionalInputValue<
            QueryParameterTypeResponse,
            Map<String, dynamic>
          >(arrayType, (value) => value.toMap()),
      'structTypes':
          pulumi.Input.mapInputValue<
            List<QueryParameterTypeStructTypesItemResponse>,
            List<Map<String, dynamic>>
          >(
            structTypes,
            (value) =>
                pulumi.Input.encodeList<
                  QueryParameterTypeStructTypesItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayType: pulumi.decodeOptionalObjectInput(
        map['arrayType'],
        QueryParameterTypeResponse.fromMap,
      ),
      structTypes: pulumi.decodeInput(
        map['structTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          QueryParameterTypeStructTypesItemResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
