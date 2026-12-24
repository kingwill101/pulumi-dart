// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_validation_response.dart';
import 'value_validation_response.dart';

/// Configuration for parameter validation.
class const ParameterValidationResponse({
  /// Validation based on regular expressions.
  required final pulumi.Input<RegexValidationResponse> regex,

  /// Validation based on a list of allowed values.
  required final pulumi.Input<ValueValidationResponse> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex':
          pulumi.Input.mapInputValue<
            RegexValidationResponse,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'values':
          pulumi.Input.mapInputValue<
            ValueValidationResponse,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeObjectInput(
        map['regex'],
        RegexValidationResponse.fromMap,
      ),
      values: pulumi.decodeObjectInput(
        map['values'],
        ValueValidationResponse.fromMap,
      ),
    );
  }
}
