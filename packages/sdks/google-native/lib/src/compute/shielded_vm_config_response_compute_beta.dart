// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Shielded VM options.
class const ShieldedVmConfigResponseComputeBeta({
  /// Defines whether the instance has integrity monitoring enabled.
  required final pulumi.Input<bool> enableIntegrityMonitoring,

  /// Defines whether the instance has Secure Boot enabled.
  required final pulumi.Input<bool> enableSecureBoot,

  /// Defines whether the instance has the vTPM enabled.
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
