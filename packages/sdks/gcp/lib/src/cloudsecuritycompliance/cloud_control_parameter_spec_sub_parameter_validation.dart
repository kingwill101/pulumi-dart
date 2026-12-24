// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_sub_parameter_validation_allowed_values.dart';
import 'cloud_control_parameter_spec_sub_parameter_validation_int_range.dart';
import 'cloud_control_parameter_spec_sub_parameter_validation_regexp_pattern.dart';

class const CloudControlParameterSpecSubParameterValidation({
  /// Allowed set of values for the parameter.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterValidationAllowedValues?
  >?
  allowedValues,

  /// Number range for number parameters.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecSubParameterValidationIntRange?>?
  intRange,

  /// Regular Expression Validator for parameter values.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterValidationRegexpPattern?
  >?
  regexpPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterValidationAllowedValues,
            Map<String, dynamic>
          >(allowedValues, (value) => value.toMap()),
      'intRange':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterValidationIntRange,
            Map<String, dynamic>
          >(intRange, (value) => value.toMap()),
      'regexpPattern':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterValidationRegexpPattern,
            Map<String, dynamic>
          >(regexpPattern, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalObjectInput(
        map['allowedValues'],
        CloudControlParameterSpecSubParameterValidationAllowedValues.fromMap,
      ),
      intRange: pulumi.decodeOptionalObjectInput(
        map['intRange'],
        CloudControlParameterSpecSubParameterValidationIntRange.fromMap,
      ),
      regexpPattern: pulumi.decodeOptionalObjectInput(
        map['regexpPattern'],
        CloudControlParameterSpecSubParameterValidationRegexpPattern.fromMap,
      ),
    );
  }
}
