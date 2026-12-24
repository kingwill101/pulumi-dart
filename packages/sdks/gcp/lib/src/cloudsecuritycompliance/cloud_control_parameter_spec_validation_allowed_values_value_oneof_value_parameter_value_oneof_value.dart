// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_validation_allowed_values_value_oneof_value_parameter_value_oneof_value_parameter_value.dart';

class const CloudControlParameterSpecValidationAllowedValuesValueOneofValueParameterValueOneofValue({
  /// The name of the parameter.
  final pulumi.Input<String?>? name,

  /// The value of the parameter.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecValidationAllowedValuesValueOneofValueParameterValueOneofValueParameterValue?
  >?
  parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameterValue':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidationAllowedValuesValueOneofValueParameterValueOneofValueParameterValue,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterValue: pulumi.decodeOptionalObjectInput(
        map['parameterValue'],
        CloudControlParameterSpecValidationAllowedValuesValueOneofValueParameterValueOneofValueParameterValue
            .fromMap,
      ),
    );
  }
}
