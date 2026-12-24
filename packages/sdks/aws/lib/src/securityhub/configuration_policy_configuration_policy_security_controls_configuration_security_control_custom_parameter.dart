// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_policy_configuration_policy_security_controls_configuration_security_control_custom_parameter_parameter.dart';

class const ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameter({
  /// An object that specifies parameter values for a control in a configuration policy. See below.
  required final pulumi.Input<
    List<
      ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameterParameter
    >
  >
  parameters,

  /// The ID of the security control. For more information see the [Security Hub controls reference] documentation.
  required final pulumi.Input<String> securityControlId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<
              ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameterParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameterParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityControlId': securityControlId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameterParameter
              .fromMap,
        ),
      ),
      securityControlId: pulumi.decodeInput(
        map['securityControlId'],
        pulumi.decodeString,
      ),
    );
  }
}
