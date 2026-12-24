// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Hierarchy Controller
class const ConfigManagementHierarchyControllerConfigResponseGkehubV1alpha({
  /// Whether hierarchical resource quota is enabled in this cluster.
  required final pulumi.Input<bool> enableHierarchicalResourceQuota,

  /// Whether pod tree labels are enabled in this cluster.
  required final pulumi.Input<bool> enablePodTreeLabels,

  /// Whether Hierarchy Controller is enabled in this cluster.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHierarchicalResourceQuota': enableHierarchicalResourceQuota,
      'enablePodTreeLabels': enablePodTreeLabels,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHierarchicalResourceQuota: pulumi.decodeInput(
        map['enableHierarchicalResourceQuota'],
        pulumi.decodeBool,
      ),
      enablePodTreeLabels: pulumi.decodeInput(
        map['enablePodTreeLabels'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
