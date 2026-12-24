// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security profile input.
class const SecurityProfileProperties({
  /// A value indicating whether confidential compute encryption to be enabled.
  final pulumi.Input<dynamic>? targetVmConfidentialEncryption,

  /// A value indicating whether integrity monitoring to be enabled.
  final pulumi.Input<dynamic>? targetVmMonitoring,

  /// A value indicating whether secure boot to be enabled.
  final pulumi.Input<dynamic>? targetVmSecureBoot,

  /// The target VM security type.
  final pulumi.Input<dynamic>? targetVmSecurityType,

  /// A value indicating whether trusted platform module to be enabled.
  final pulumi.Input<dynamic>? targetVmTpm,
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
        (value) => value,
      ),
      targetVmMonitoring: pulumi.decodeOptionalInput(
        map['targetVmMonitoring'],
        (value) => value,
      ),
      targetVmSecureBoot: pulumi.decodeOptionalInput(
        map['targetVmSecureBoot'],
        (value) => value,
      ),
      targetVmSecurityType: pulumi.decodeOptionalInput(
        map['targetVmSecurityType'],
        (value) => value,
      ),
      targetVmTpm: pulumi.decodeOptionalInput(
        map['targetVmTpm'],
        (value) => value,
      ),
    );
  }
}
