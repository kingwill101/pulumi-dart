// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolNodeConfigShieldedInstanceConfig({
  /// Defines whether the instance has integrity monitoring enabled.
  final pulumi.Input<bool?>? enableIntegrityMonitoring,

  /// Defines whether the instance has Secure Boot enabled.
  final pulumi.Input<bool?>? enableSecureBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIntegrityMonitoring': ?enableIntegrityMonitoring,
      'enableSecureBoot': ?enableSecureBoot,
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
    );
  }
}
