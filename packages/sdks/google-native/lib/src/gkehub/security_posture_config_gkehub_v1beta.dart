// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_posture_config_mode_gkehub_v1beta.dart';
import 'security_posture_config_vulnerability_mode_gkehub_v1beta.dart';

/// SecurityPostureConfig defines the flags needed to enable/disable features for the Security Posture API.
class const SecurityPostureConfigGkehubV1beta({
  /// Sets which mode to use for Security Posture features.
  final pulumi.Input<SecurityPostureConfigModeGkehubV1beta?>? mode,

  /// Sets which mode to use for vulnerability scanning.
  final pulumi.Input<SecurityPostureConfigVulnerabilityModeGkehubV1beta?>?
  vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigModeGkehubV1beta,
            String
          >(mode, (value) => value.wireValue),
      'vulnerabilityMode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigVulnerabilityModeGkehubV1beta,
            String
          >(vulnerabilityMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        SecurityPostureConfigModeGkehubV1beta.fromValue,
      ),
      vulnerabilityMode: pulumi.decodeEnumOptionalInput(
        map['vulnerabilityMode'],
        SecurityPostureConfigVulnerabilityModeGkehubV1beta.fromValue,
      ),
    );
  }
}
