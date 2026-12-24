// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkspaceEnhancedSecurityCompliance({
  /// Whether automatic cluster updates for this workspace is enabled.
  required final pulumi.Input<bool> automaticClusterUpdateEnabled,

  /// Whether compliance security profile for this workspace is enabled.
  required final pulumi.Input<bool> complianceSecurityProfileEnabled,

  /// A list of standards enforced on this workspace.
  required final pulumi.Input<List<String>> complianceSecurityProfileStandards,

  /// Whether enhanced security monitoring for this workspace is enabled.
  required final pulumi.Input<bool> enhancedSecurityMonitoringEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticClusterUpdateEnabled': automaticClusterUpdateEnabled,
      'complianceSecurityProfileEnabled': complianceSecurityProfileEnabled,
      'complianceSecurityProfileStandards': complianceSecurityProfileStandards,
      'enhancedSecurityMonitoringEnabled': enhancedSecurityMonitoringEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticClusterUpdateEnabled: pulumi.decodeInput(
        map['automaticClusterUpdateEnabled'],
        pulumi.decodeBool,
      ),
      complianceSecurityProfileEnabled: pulumi.decodeInput(
        map['complianceSecurityProfileEnabled'],
        pulumi.decodeBool,
      ),
      complianceSecurityProfileStandards: pulumi.decodeInput(
        map['complianceSecurityProfileStandards'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enhancedSecurityMonitoringEnabled: pulumi.decodeInput(
        map['enhancedSecurityMonitoringEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
