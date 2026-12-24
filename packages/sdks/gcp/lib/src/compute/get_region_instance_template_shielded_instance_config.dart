// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateShieldedInstanceConfig({
  /// - Compare the most recent boot measurements to the integrity policy baseline and return a pair of pass/fail results depending on whether they match or not. Defaults to true.
  required final pulumi.Input<bool> enableIntegrityMonitoring,

  /// - Verify the digital signature of all boot components, and halt the boot process if signature verification fails. Defaults to false.
  required final pulumi.Input<bool> enableSecureBoot,

  /// - Use a virtualized trusted platform module, which is a specialized computer chip you can use to encrypt objects like keys and certificates. Defaults to true.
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
