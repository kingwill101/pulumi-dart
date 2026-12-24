// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_policy_configuration_policy_security_controls_configuration_security_control_custom_parameter.dart';

class const ConfigurationPolicyConfigurationPolicySecurityControlsConfiguration({
  /// A list of security controls that are disabled in the configuration policy Security Hub enables all other controls (including newly released controls) other than the listed controls. Conflicts with `enabledControlIdentifiers`.
  final pulumi.Input<List<String>?>? disabledControlIdentifiers,

  /// A list of security controls that are enabled in the configuration policy. Security Hub disables all other controls (including newly released controls) other than the listed controls. Conflicts with `disabledControlIdentifiers`.
  final pulumi.Input<List<String>?>? enabledControlIdentifiers,

  /// A list of control parameter customizations that are included in a configuration policy. Include multiple blocks to define multiple control custom parameters. See below.
  final pulumi.Input<
    List<
      ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameter
    >?
  >?
  securityControlCustomParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledControlIdentifiers': ?disabledControlIdentifiers,
      'enabledControlIdentifiers': ?enabledControlIdentifiers,
      'securityControlCustomParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameter
            >,
            List<Map<String, dynamic>>
          >(
            securityControlCustomParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledControlIdentifiers: pulumi.decodeOptionalInput(
        map['disabledControlIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabledControlIdentifiers: pulumi.decodeOptionalInput(
        map['enabledControlIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityControlCustomParameters: pulumi.decodeOptionalInput(
        map['securityControlCustomParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationPolicyConfigurationPolicySecurityControlsConfigurationSecurityControlCustomParameter
              .fromMap,
        ),
      ),
    );
  }
}
