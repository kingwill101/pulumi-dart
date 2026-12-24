// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type_response.dart';
import 'query_parameter_value_response.dart';

class const QueryParameterResponse({
  /// [Optional] If unset, this is a positional parameter. Otherwise, should be unique within a query.
  required final pulumi.Input<String> name,

  /// [Required] The type of this parameter.
  required final pulumi.Input<QueryParameterTypeResponse> parameterType,

  /// [Required] The value of this parameter.
  required final pulumi.Input<QueryParameterValueResponse> parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameterType':
          pulumi.Input.mapInputValue<
            QueryParameterTypeResponse,
            Map<String, dynamic>
          >(parameterType, (value) => value.toMap()),
      'parameterValue':
          pulumi.Input.mapInputValue<
            QueryParameterValueResponse,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterType: pulumi.decodeObjectInput(
        map['parameterType'],
        QueryParameterTypeResponse.fromMap,
      ),
      parameterValue: pulumi.decodeObjectInput(
        map['parameterValue'],
        QueryParameterValueResponse.fromMap,
      ),
    );
  }
}
