// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Shielded Instance options.
class const ShieldedInstanceConfigComputeBeta({
  /// Defines whether the instance has integrity monitoring enabled. Enabled by default.
  final pulumi.Input<bool?>? enableIntegrityMonitoring,

  /// Defines whether the instance has Secure Boot enabled. Disabled by default.
  final pulumi.Input<bool?>? enableSecureBoot,

  /// Defines whether the instance has the vTPM enabled. Enabled by default.
  final pulumi.Input<bool?>? enableVtpm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIntegrityMonitoring': ?enableIntegrityMonitoring,
      'enableSecureBoot': ?enableSecureBoot,
      'enableVtpm': ?enableVtpm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIntegrityMonitoring: pulumi.decodeOptionalInput(
        map['enableIntegrityMonitoring'],
        pulumi.decodeBool,
      ),
      enableSecureBoot: pulumi.decodeOptionalInput(
        map['enableSecureBoot'],
        pulumi.decodeBool,
      ),
      enableVtpm: pulumi.decodeOptionalInput(
        map['enableVtpm'],
        pulumi.decodeBool,
      ),
    );
  }
}
