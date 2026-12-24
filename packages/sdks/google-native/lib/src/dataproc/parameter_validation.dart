// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_validation.dart';
import 'value_validation.dart';

/// Configuration for parameter validation.
class const ParameterValidation({
  /// Validation based on regular expressions.
  final pulumi.Input<RegexValidation?>? regex,

  /// Validation based on a list of allowed values.
  final pulumi.Input<ValueValidation?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            RegexValidation,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            ValueValidation,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        RegexValidation.fromMap,
      ),
      values: pulumi.decodeOptionalObjectInput(
        map['values'],
        ValueValidation.fromMap,
      ),
    );
  }
}
