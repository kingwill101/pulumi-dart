// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceEnhancedSecurityCompliance({
  /// Enables automatic cluster updates for this workspace. Defaults to `false`.
  final pulumi.Input<bool?>? automaticClusterUpdateEnabled,

  /// Enables compliance security profile for this workspace. Defaults to `false`.
  ///
  /// &gt; **Note:** Changing the value of `complianceSecurityProfileEnabled` from `true` to `false` forces a replacement of the Databricks workspace.
  ///
  /// &gt; **Note:** The attributes `automaticClusterUpdateEnabled` and `enhancedSecurityMonitoringEnabled` must be set to `true` in order to set `complianceSecurityProfileEnabled` to `true`.
  final pulumi.Input<bool?>? complianceSecurityProfileEnabled,

  /// A list of standards to enforce on this workspace. Possible values include `HIPAA`, `PCI_DSS`, `FEDRAMP_MODERATE`, `IRAP_PROTECTED`, `FEDRAMP_HIGH`, `FEDRAMP_IL5`, `ITAR_EAR`, `CYBER_ESSENTIAL_PLUS`, `CANADA_PROTECTED_B`, `ISMAP`, `HITRUST`, `K_FSI`, `GERMANY_C5`, and `GERMANY_TISAX`
  ///
  /// &gt; **Note:** `complianceSecurityProfileEnabled` must be set to `true` in order to use `complianceSecurityProfileStandards`.
  ///
  /// &gt; **Note:** Removing a standard from the `complianceSecurityProfileStandards` list forces a replacement of the Databricks workspace.
  final pulumi.Input<List<String>?>? complianceSecurityProfileStandards,

  /// Enables enhanced security monitoring for this workspace. Defaults to `false`.
  final pulumi.Input<bool?>? enhancedSecurityMonitoringEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticClusterUpdateEnabled': ?automaticClusterUpdateEnabled,
      'complianceSecurityProfileEnabled': ?complianceSecurityProfileEnabled,
      'complianceSecurityProfileStandards': ?complianceSecurityProfileStandards,
      'enhancedSecurityMonitoringEnabled': ?enhancedSecurityMonitoringEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticClusterUpdateEnabled: pulumi.decodeOptionalInput(
        map['automaticClusterUpdateEnabled'],
        pulumi.decodeBool,
      ),
      complianceSecurityProfileEnabled: pulumi.decodeOptionalInput(
        map['complianceSecurityProfileEnabled'],
        pulumi.decodeBool,
      ),
      complianceSecurityProfileStandards: pulumi.decodeOptionalInput(
        map['complianceSecurityProfileStandards'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enhancedSecurityMonitoringEnabled: pulumi.decodeOptionalInput(
        map['enhancedSecurityMonitoringEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
