// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_validation_response_dataproc_v1beta2.dart';
import 'value_validation_response_dataproc_v1beta2.dart';

/// Configuration for parameter validation.
class const ParameterValidationResponseDataprocV1beta2({
  /// Validation based on regular expressions.
  required final pulumi.Input<RegexValidationResponseDataprocV1beta2> regex,

  /// Validation based on a list of allowed values.
  required final pulumi.Input<ValueValidationResponseDataprocV1beta2> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex':
          pulumi.Input.mapInputValue<
            RegexValidationResponseDataprocV1beta2,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'values':
          pulumi.Input.mapInputValue<
            ValueValidationResponseDataprocV1beta2,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeObjectInput(
        map['regex'],
        RegexValidationResponseDataprocV1beta2.fromMap,
      ),
      values: pulumi.decodeObjectInput(
        map['values'],
        ValueValidationResponseDataprocV1beta2.fromMap,
      ),
    );
  }
}
