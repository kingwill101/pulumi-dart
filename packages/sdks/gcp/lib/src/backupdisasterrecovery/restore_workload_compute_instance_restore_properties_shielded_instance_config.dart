// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesShieldedInstanceConfig({
  /// (Optional)
  final pulumi.Input<bool?>? enableIntegrityMonitoring,

  /// (Optional)
  final pulumi.Input<bool?>? enableSecureBoot,

  /// (Optional)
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
