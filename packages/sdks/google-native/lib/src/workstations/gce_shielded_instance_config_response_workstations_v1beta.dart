// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Compute Engine Shielded instance options.
class const GceShieldedInstanceConfigResponseWorkstationsV1beta({
  /// Optional. Whether the instance has integrity monitoring enabled.
  required final pulumi.Input<bool> enableIntegrityMonitoring,

  /// Optional. Whether the instance has Secure Boot enabled.
  required final pulumi.Input<bool> enableSecureBoot,

  /// Optional. Whether the instance has the vTPM enabled.
  required final pulumi.Input<bool> enableVtpm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIntegrityMonitoring': enableIntegrityMonitoring,
      'enableSecureBoot': enableSecureBoot,
      'enableVtpm': enableVtpm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIntegrityMonitoring: pulumi.decodeInput(
        map['enableIntegrityMonitoring'],
        pulumi.decodeBool,
      ),
      enableSecureBoot: pulumi.decodeInput(
        map['enableSecureBoot'],
        pulumi.decodeBool,
      ),
      enableVtpm: pulumi.decodeInput(map['enableVtpm'], pulumi.decodeBool),
    );
  }
}
