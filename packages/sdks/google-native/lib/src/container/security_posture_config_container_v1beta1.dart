// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_posture_config_mode_container_v1beta1.dart';
import 'security_posture_config_vulnerability_mode_container_v1beta1.dart';

/// SecurityPostureConfig defines the flags needed to enable/disable features for the Security Posture API.
class const SecurityPostureConfigContainerV1beta1({
  /// Sets which mode to use for Security Posture features.
  final pulumi.Input<SecurityPostureConfigModeContainerV1beta1?>? mode,

  /// Sets which mode to use for vulnerability scanning.
  final pulumi.Input<SecurityPostureConfigVulnerabilityModeContainerV1beta1?>?
  vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigModeContainerV1beta1,
            String
          >(mode, (value) => value.wireValue),
      'vulnerabilityMode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigVulnerabilityModeContainerV1beta1,
            String
          >(vulnerabilityMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        SecurityPostureConfigModeContainerV1beta1.fromValue,
      ),
      vulnerabilityMode: pulumi.decodeEnumOptionalInput(
        map['vulnerabilityMode'],
        SecurityPostureConfigVulnerabilityModeContainerV1beta1.fromValue,
      ),
    );
  }
}
