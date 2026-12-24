// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Hierarchy Controller
class const ConfigManagementHierarchyControllerConfigGkehubV1alpha({
  /// Whether hierarchical resource quota is enabled in this cluster.
  final pulumi.Input<bool?>? enableHierarchicalResourceQuota,

  /// Whether pod tree labels are enabled in this cluster.
  final pulumi.Input<bool?>? enablePodTreeLabels,

  /// Whether Hierarchy Controller is enabled in this cluster.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHierarchicalResourceQuota': ?enableHierarchicalResourceQuota,
      'enablePodTreeLabels': ?enablePodTreeLabels,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHierarchicalResourceQuota: pulumi.decodeOptionalInput(
        map['enableHierarchicalResourceQuota'],
        pulumi.decodeBool,
      ),
      enablePodTreeLabels: pulumi.decodeOptionalInput(
        map['enablePodTreeLabels'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
