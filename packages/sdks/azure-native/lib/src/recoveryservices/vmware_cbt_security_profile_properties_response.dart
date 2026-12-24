// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareCbt security profile input.
class const VMwareCbtSecurityProfilePropertiesResponse({
  /// A value indicating whether confidential compute encryption to be enabled.
  final pulumi.Input<String?>? isTargetVmConfidentialEncryptionEnabled,

  /// A value indicating whether integrity monitoring to be enabled.
  final pulumi.Input<String?>? isTargetVmIntegrityMonitoringEnabled,

  /// A value indicating whether secure boot to be enabled.
  final pulumi.Input<String?>? isTargetVmSecureBootEnabled,

  /// A value indicating whether trusted platform module to be enabled.
  final pulumi.Input<String?>? isTargetVmTpmEnabled,

  /// The target VM security type.
  final pulumi.Input<String?>? targetVmSecurityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isTargetVmConfidentialEncryptionEnabled':
          ?isTargetVmConfidentialEncryptionEnabled,
      'isTargetVmIntegrityMonitoringEnabled':
          ?isTargetVmIntegrityMonitoringEnabled,
      'isTargetVmSecureBootEnabled': ?isTargetVmSecureBootEnabled,
      'isTargetVmTpmEnabled': ?isTargetVmTpmEnabled,
      'targetVmSecurityType': ?targetVmSecurityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isTargetVmConfidentialEncryptionEnabled: pulumi.decodeOptionalInput(
        map['isTargetVmConfidentialEncryptionEnabled'],
        pulumi.decodeString,
      ),
      isTargetVmIntegrityMonitoringEnabled: pulumi.decodeOptionalInput(
        map['isTargetVmIntegrityMonitoringEnabled'],
        pulumi.decodeString,
      ),
      isTargetVmSecureBootEnabled: pulumi.decodeOptionalInput(
        map['isTargetVmSecureBootEnabled'],
        pulumi.decodeString,
      ),
      isTargetVmTpmEnabled: pulumi.decodeOptionalInput(
        map['isTargetVmTpmEnabled'],
        pulumi.decodeString,
      ),
      targetVmSecurityType: pulumi.decodeOptionalInput(
        map['targetVmSecurityType'],
        pulumi.decodeString,
      ),
    );
  }
}
