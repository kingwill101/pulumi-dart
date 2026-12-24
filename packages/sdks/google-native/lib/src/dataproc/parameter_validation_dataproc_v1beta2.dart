// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_validation_dataproc_v1beta2.dart';
import 'value_validation_dataproc_v1beta2.dart';

/// Configuration for parameter validation.
class const ParameterValidationDataprocV1beta2({
  /// Validation based on regular expressions.
  final pulumi.Input<RegexValidationDataprocV1beta2?>? regex,

  /// Validation based on a list of allowed values.
  final pulumi.Input<ValueValidationDataprocV1beta2?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            RegexValidationDataprocV1beta2,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            ValueValidationDataprocV1beta2,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        RegexValidationDataprocV1beta2.fromMap,
      ),
      values: pulumi.decodeOptionalObjectInput(
        map['values'],
        ValueValidationDataprocV1beta2.fromMap,
      ),
    );
  }
}
