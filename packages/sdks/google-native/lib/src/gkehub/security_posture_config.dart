// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_posture_config_mode.dart';
import 'security_posture_config_vulnerability_mode.dart';

/// SecurityPostureConfig defines the flags needed to enable/disable features for the Security Posture API.
class const SecurityPostureConfig({
  /// Sets which mode to use for Security Posture features.
  final pulumi.Input<SecurityPostureConfigMode?>? mode,

  /// Sets which mode to use for vulnerability scanning.
  final pulumi.Input<SecurityPostureConfigVulnerabilityMode?>?
  vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigMode,
            String
          >(mode, (value) => value.wireValue),
      'vulnerabilityMode':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigVulnerabilityMode,
            String
          >(vulnerabilityMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        SecurityPostureConfigMode.fromValue,
      ),
      vulnerabilityMode: pulumi.decodeEnumOptionalInput(
        map['vulnerabilityMode'],
        SecurityPostureConfigVulnerabilityMode.fromValue,
      ),
    );
  }
}
