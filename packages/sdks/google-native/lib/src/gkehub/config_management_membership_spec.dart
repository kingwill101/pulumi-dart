// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_config_sync.dart';
import 'config_management_hierarchy_controller_config.dart';
import 'config_management_policy_controller.dart';

/// **Anthos Config Management**: Configuration for a single cluster. Intended to parallel the ConfigManagement CR.
class const ConfigManagementMembershipSpec({
  /// The user-specified cluster name used by Config Sync cluster-name-selector annotation or ClusterSelector, for applying configs to only a subset of clusters. Omit this field if the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector. Set this field if a name different from the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector.
  final pulumi.Input<String?>? cluster,

  /// Config Sync configuration for the cluster.
  final pulumi.Input<ConfigManagementConfigSync?>? configSync,

  /// Hierarchy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementHierarchyControllerConfig?>?
  hierarchyController,

  /// Policy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementPolicyController?>? policyController,

  /// Version of ACM installed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': ?cluster,
      'configSync':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementConfigSync,
            Map<String, dynamic>
          >(configSync, (value) => value.toMap()),
      'hierarchyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementHierarchyControllerConfig,
            Map<String, dynamic>
          >(hierarchyController, (value) => value.toMap()),
      'policyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementPolicyController,
            Map<String, dynamic>
          >(policyController, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      configSync: pulumi.decodeOptionalObjectInput(
        map['configSync'],
        ConfigManagementConfigSync.fromMap,
      ),
      hierarchyController: pulumi.decodeOptionalObjectInput(
        map['hierarchyController'],
        ConfigManagementHierarchyControllerConfig.fromMap,
      ),
      policyController: pulumi.decodeOptionalObjectInput(
        map['policyController'],
        ConfigManagementPolicyController.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
