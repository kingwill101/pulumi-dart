// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type.dart';
import 'query_parameter_value.dart';

class const QueryParameter({
  /// [Optional] If unset, this is a positional parameter. Otherwise, should be unique within a query.
  final pulumi.Input<String?>? name,

  /// [Required] The type of this parameter.
  final pulumi.Input<QueryParameterType?>? parameterType,

  /// [Required] The value of this parameter.
  final pulumi.Input<QueryParameterValue?>? parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameterType':
          ?pulumi.Input.mapOptionalInputValue<
            QueryParameterType,
            Map<String, dynamic>
          >(parameterType, (value) => value.toMap()),
      'parameterValue':
          ?pulumi.Input.mapOptionalInputValue<
            QueryParameterValue,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterType: pulumi.decodeOptionalObjectInput(
        map['parameterType'],
        QueryParameterType.fromMap,
      ),
      parameterValue: pulumi.decodeOptionalObjectInput(
        map['parameterValue'],
        QueryParameterValue.fromMap,
      ),
    );
  }
}
