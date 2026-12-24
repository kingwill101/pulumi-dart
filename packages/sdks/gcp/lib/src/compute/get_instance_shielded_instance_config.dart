// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceShieldedInstanceConfig({
  /// - Whether integrity monitoring is enabled for the instance.
  required final pulumi.Input<bool> enableIntegrityMonitoring,

  /// - Whether secure boot is enabled for the instance.
  required final pulumi.Input<bool> enableSecureBoot,

  /// - Whether the instance uses vTPM.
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
