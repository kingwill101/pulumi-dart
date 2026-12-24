// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigGceClusterConfigShieldedInstanceConfig({
  /// Defines whether instances have [Integrity Monitoring](https://docs.cloud.google.com/compute/shielded-vm/docs/shielded-vm#integrity-monitoring) enabled.
  final pulumi.Input<bool?>? enableIntegrityMonitoring,

  /// Defines whether instances have [Secure Boot](https://docs.cloud.google.com/compute/shielded-vm/docs/shielded-vm#secure-boot) enabled.
  final pulumi.Input<bool?>? enableSecureBoot,

  /// Defines whether instances have the [vTPM](https://docs.cloud.google.com/compute/shielded-vm/docs/shielded-vm#vtpm) enabled.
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
