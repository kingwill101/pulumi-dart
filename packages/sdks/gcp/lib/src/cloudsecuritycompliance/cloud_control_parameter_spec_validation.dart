// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_validation_allowed_values.dart';
import 'cloud_control_parameter_spec_validation_int_range.dart';
import 'cloud_control_parameter_spec_validation_regexp_pattern.dart';

class const CloudControlParameterSpecValidation({
  /// Allowed set of values for the parameter.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecValidationAllowedValues?>?
  allowedValues,

  /// Number range for number parameters.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecValidationIntRange?>? intRange,

  /// Regular Expression Validator for parameter values.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecValidationRegexpPattern?>?
  regexpPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationAllowedValues,
            Map<String, dynamic>
          >(allowedValues, (value) => value.toMap()),
      'intRange':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationIntRange,
            Map<String, dynamic>
          >(intRange, (value) => value.toMap()),
      'regexpPattern':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationRegexpPattern,
            Map<String, dynamic>
          >(regexpPattern, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalObjectInput(
        map['allowedValues'],
        CloudControlParameterSpecValidationAllowedValues.fromMap,
      ),
      intRange: pulumi.decodeOptionalObjectInput(
        map['intRange'],
        CloudControlParameterSpecValidationIntRange.fromMap,
      ),
      regexpPattern: pulumi.decodeOptionalObjectInput(
        map['regexpPattern'],
        CloudControlParameterSpecValidationRegexpPattern.fromMap,
      ),
    );
  }
}
