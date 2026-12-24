// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_validation_allowed_values_value.dart';

class const CloudControlParameterSpecValidationAllowedValues({
  /// List of allowed values for the parameter.
  /// Structure is documented below.
  required final pulumi.Input<
    List<CloudControlParameterSpecValidationAllowedValuesValue>
  >
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          pulumi.Input.mapInputValue<
            List<CloudControlParameterSpecValidationAllowedValuesValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  CloudControlParameterSpecValidationAllowedValuesValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudControlParameterSpecValidationAllowedValuesValue.fromMap,
        ),
      ),
    );
  }
}
