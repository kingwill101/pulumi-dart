// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security profile input.
class const SecurityProfilePropertiesResponse({
  /// A value indicating whether confidential compute encryption to be enabled.
  final pulumi.Input<String?>? targetVmConfidentialEncryption,

  /// A value indicating whether integrity monitoring to be enabled.
  final pulumi.Input<String?>? targetVmMonitoring,

  /// A value indicating whether secure boot to be enabled.
  final pulumi.Input<String?>? targetVmSecureBoot,

  /// The target VM security type.
  final pulumi.Input<String?>? targetVmSecurityType,

  /// A value indicating whether trusted platform module to be enabled.
  final pulumi.Input<String?>? targetVmTpm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetVmConfidentialEncryption': ?targetVmConfidentialEncryption,
      'targetVmMonitoring': ?targetVmMonitoring,
      'targetVmSecureBoot': ?targetVmSecureBoot,
      'targetVmSecurityType': ?targetVmSecurityType,
      'targetVmTpm': ?targetVmTpm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetVmConfidentialEncryption: pulumi.decodeOptionalInput(
        map['targetVmConfidentialEncryption'],
        pulumi.decodeString,
      ),
      targetVmMonitoring: pulumi.decodeOptionalInput(
        map['targetVmMonitoring'],
        pulumi.decodeString,
      ),
      targetVmSecureBoot: pulumi.decodeOptionalInput(
        map['targetVmSecureBoot'],
        pulumi.decodeString,
      ),
      targetVmSecurityType: pulumi.decodeOptionalInput(
        map['targetVmSecurityType'],
        pulumi.decodeString,
      ),
      targetVmTpm: pulumi.decodeOptionalInput(
        map['targetVmTpm'],
        pulumi.decodeString,
      ),
    );
  }
}
