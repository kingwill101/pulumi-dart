// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_binauthz_config_gkehub_v1beta.dart';
import 'config_management_config_sync_gkehub_v1beta.dart';
import 'config_management_hierarchy_controller_config_gkehub_v1beta.dart';
import 'config_management_policy_controller_gkehub_v1beta.dart';

/// **Anthos Config Management**: Configuration for a single cluster. Intended to parallel the ConfigManagement CR.
class const ConfigManagementMembershipSpecGkehubV1beta({
  /// Binauthz conifguration for the cluster. Deprecated: This field will be ignored and should not be set.
  final pulumi.Input<ConfigManagementBinauthzConfigGkehubV1beta?>? binauthz,

  /// The user-specified cluster name used by Config Sync cluster-name-selector annotation or ClusterSelector, for applying configs to only a subset of clusters. Omit this field if the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector. Set this field if a name different from the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector.
  final pulumi.Input<String?>? cluster,

  /// Config Sync configuration for the cluster.
  final pulumi.Input<ConfigManagementConfigSyncGkehubV1beta?>? configSync,

  /// Hierarchy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementHierarchyControllerConfigGkehubV1beta?>?
  hierarchyController,

  /// Policy Controller configuration for the cluster.
  final pulumi.Input<ConfigManagementPolicyControllerGkehubV1beta?>?
  policyController,

  /// Version of ACM installed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binauthz':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementBinauthzConfigGkehubV1beta,
            Map<String, dynamic>
          >(binauthz, (value) => value.toMap()),
      'cluster': ?cluster,
      'configSync':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementConfigSyncGkehubV1beta,
            Map<String, dynamic>
          >(configSync, (value) => value.toMap()),
      'hierarchyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementHierarchyControllerConfigGkehubV1beta,
            Map<String, dynamic>
          >(hierarchyController, (value) => value.toMap()),
      'policyController':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementPolicyControllerGkehubV1beta,
            Map<String, dynamic>
          >(policyController, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binauthz: pulumi.decodeOptionalObjectInput(
        map['binauthz'],
        ConfigManagementBinauthzConfigGkehubV1beta.fromMap,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      configSync: pulumi.decodeOptionalObjectInput(
        map['configSync'],
        ConfigManagementConfigSyncGkehubV1beta.fromMap,
      ),
      hierarchyController: pulumi.decodeOptionalObjectInput(
        map['hierarchyController'],
        ConfigManagementHierarchyControllerConfigGkehubV1beta.fromMap,
      ),
      policyController: pulumi.decodeOptionalObjectInput(
        map['policyController'],
        ConfigManagementPolicyControllerGkehubV1beta.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
