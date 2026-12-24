// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_sub_parameter_validation_allowed_values_value_oneof_value_parameter_value_oneof_value.dart';
import 'cloud_control_parameter_spec_sub_parameter_validation_allowed_values_value_oneof_value_parameter_value_string_list_value.dart';

class const CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValue({
  /// Represents a boolean value.
  final pulumi.Input<bool?>? boolValue,

  /// Represents a double value.
  final pulumi.Input<double?>? numberValue,

  /// Sub-parameter values, in JSON format.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueOneofValue?
  >?
  oneofValue,

  /// A list of strings.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueStringListValue?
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
            CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueOneofValue,
            Map<String, dynamic>
          >(oneofValue, (value) => value.toMap()),
      'stringListValue':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueStringListValue,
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
        CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueOneofValue
            .fromMap,
      ),
      stringListValue: pulumi.decodeOptionalObjectInput(
        map['stringListValue'],
        CloudControlParameterSpecSubParameterValidationAllowedValuesValueOneofValueParameterValueStringListValue
            .fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
