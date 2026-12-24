// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_policy_configuration_policy_security_controls_configuration.dart';

class const ConfigurationPolicyConfigurationPolicy({
  /// A list that defines which security standards are enabled in the configuration policy. It must be defined if `serviceEnabled` is set to true.
  final pulumi.Input<List<String>?>? enabledStandardArns,

  /// Defines which security controls are enabled in the configuration policy and any customizations to parameters affecting them. It must be defined if `serviceEnabled` is set to true. See below.
  final pulumi.Input<
    ConfigurationPolicyConfigurationPolicySecurityControlsConfiguration?
  >?
  securityControlsConfiguration,

  /// Indicates whether Security Hub is enabled in the policy.
  required final pulumi.Input<bool> serviceEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledStandardArns': ?enabledStandardArns,
      'securityControlsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationPolicyConfigurationPolicySecurityControlsConfiguration,
            Map<String, dynamic>
          >(securityControlsConfiguration, (value) => value.toMap()),
      'serviceEnabled': serviceEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledStandardArns: pulumi.decodeOptionalInput(
        map['enabledStandardArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityControlsConfiguration: pulumi.decodeOptionalObjectInput(
        map['securityControlsConfiguration'],
        ConfigurationPolicyConfigurationPolicySecurityControlsConfiguration
            .fromMap,
      ),
      serviceEnabled: pulumi.decodeInput(
        map['serviceEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
