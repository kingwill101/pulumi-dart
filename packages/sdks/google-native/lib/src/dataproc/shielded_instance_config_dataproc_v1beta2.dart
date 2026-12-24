// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Shielded Instance Config for clusters using Compute Engine Shielded VMs (https://cloud.google.com/security/shielded-cloud/shielded-vm).
class const ShieldedInstanceConfigDataprocV1beta2({
  /// Optional. Defines whether instances have integrity monitoring enabled.
  final pulumi.Input<bool?>? enableIntegrityMonitoring,

  /// Optional. Defines whether instances have Secure Boot enabled.
  final pulumi.Input<bool?>? enableSecureBoot,

  /// Optional. Defines whether instances have the vTPM enabled.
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
