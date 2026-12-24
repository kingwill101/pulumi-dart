// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_binauthz_config.dart';
import 'config_management_config_sync_gkehub_v1alpha.dart';
import 'config_management_hierarchy_controller_config_gkehub_v1alpha.dart';
import 'config_management_policy_controller_gkehub_v1alpha.dart';

/// **Anthos Config Management**: Configuration for a single cluster. Intended to parallel the ConfigManagement CR.
class const ConfigManagementMembershipSpecGkehubV1alpha({
  /// Binauthz conifguration for the cluster. Deprecated: This field will be ignored and should not be set.
  final pulumi.Input<ConfigManagementBinauthzConfig?>? binauthz,

  /// The user-specified cluster name used by Config Sync cluster-name-selector annotation or ClusterSelector, for applying configs to only a subset of clusters. Omit this field if the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector. Set this field if a name different from the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector.
  final pulumi.Input<String?>? cluster,

  /// Config Sync configuration for the cluster.
  final pulumi.Input<ConfigManagementConfigSyncGkehubV1alpha?>? configSync,

  /// Hierarchy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementHierarchyControllerConfigGkehubV1alpha?>?
  hierarchyController,

  /// Policy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementPolicyControllerGkehubV1alpha?>?
  policyController,

  /// Version of ACM installed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binauthz':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementBinauthzConfig,
            Map<String, dynamic>
          >(binauthz, (value) => value.toMap()),
      'cluster': ?cluster,
      'configSync':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementConfigSyncGkehubV1alpha,
            Map<String, dynamic>
          >(configSync, (value) => value.toMap()),
      'hierarchyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementHierarchyControllerConfigGkehubV1alpha,
            Map<String, dynamic>
          >(hierarchyController, (value) => value.toMap()),
      'policyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementPolicyControllerGkehubV1alpha,
            Map<String, dynamic>
          >(policyController, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binauthz: pulumi.decodeOptionalObjectInput(
        map['binauthz'],
        ConfigManagementBinauthzConfig.fromMap,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      configSync: pulumi.decodeOptionalObjectInput(
        map['configSync'],
        ConfigManagementConfigSyncGkehubV1alpha.fromMap,
      ),
      hierarchyController: pulumi.decodeOptionalObjectInput(
        map['hierarchyController'],
        ConfigManagementHierarchyControllerConfigGkehubV1alpha.fromMap,
      ),
      policyController: pulumi.decodeOptionalObjectInput(
        map['policyController'],
        ConfigManagementPolicyControllerGkehubV1alpha.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
