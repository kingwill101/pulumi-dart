// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_validation_allowed_values_value_oneof_value.dart';
import 'cloud_control_parameter_spec_validation_allowed_values_value_string_list_value.dart';

class const CloudControlParameterSpecValidationAllowedValuesValue({
  /// Represents a boolean value.
  final pulumi.Input<bool?>? boolValue,

  /// Represents a double value.
  final pulumi.Input<double?>? numberValue,

  /// Sub-parameter values.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecValidationAllowedValuesValueOneofValue?
  >?
  oneofValue,

  /// A list of strings.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecValidationAllowedValuesValueStringListValue?
  >?
  stringListValue,

  /// Represents a string value.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': ?boolValue,
      'numberValue': ?numberValue,
      'oneofValue':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationAllowedValuesValueOneofValue,
            Map<String, dynamic>
          >(oneofValue, (value) => value.toMap()),
      'stringListValue':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationAllowedValuesValueStringListValue,
            Map<String, dynamic>
          >(stringListValue, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeOptionalInput(
        map['boolValue'],
        pulumi.decodeBool,
      ),
      numberValue: pulumi.decodeOptionalInput(
        map['numberValue'],
        pulumi.decodeNumber,
      ),
      oneofValue: pulumi.decodeOptionalObjectInput(
        map['oneofValue'],
        CloudControlParameterSpecValidationAllowedValuesValueOneofValue.fromMap,
      ),
      stringListValue: pulumi.decodeOptionalObjectInput(
        map['stringListValue'],
        CloudControlParameterSpecValidationAllowedValuesValueStringListValue
            .fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
