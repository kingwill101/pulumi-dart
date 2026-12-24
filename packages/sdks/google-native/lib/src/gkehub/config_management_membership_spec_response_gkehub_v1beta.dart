// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_binauthz_config_response_gkehub_v1beta.dart';
import 'config_management_config_sync_response_gkehub_v1beta.dart';
import 'config_management_hierarchy_controller_config_response_gkehub_v1beta.dart';
import 'config_management_policy_controller_response_gkehub_v1beta.dart';

/// **Anthos Config Management**: Configuration for a single cluster. Intended to parallel the ConfigManagement CR.
class const ConfigManagementMembershipSpecResponseGkehubV1beta({
  /// Binauthz conifguration for the cluster. Deprecated: This field will be ignored and should not be set.
  required final pulumi.Input<
    ConfigManagementBinauthzConfigResponseGkehubV1beta
  >
  binauthz,

  /// The user-specified cluster name used by Config Sync cluster-name-selector annotation or ClusterSelector, for applying configs to only a subset of clusters. Omit this field if the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector. Set this field if a name different from the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector.
  required final pulumi.Input<String> cluster,

  /// Config Sync configuration for the cluster.
  required final pulumi.Input<ConfigManagementConfigSyncResponseGkehubV1beta>
  configSync,

  /// Hierarchy Controller configuration for the cluster.
  required final pulumi.Input<
    ConfigManagementHierarchyControllerConfigResponseGkehubV1beta
  >
  hierarchyController,

  /// Policy Controller configuration for the cluster.
  required final pulumi.Input<
    ConfigManagementPolicyControllerResponseGkehubV1beta
  >
  policyController,

  /// Version of ACM installed.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binauthz':
          pulumi.Input.mapInputValue<
            ConfigManagementBinauthzConfigResponseGkehubV1beta,
            Map<String, dynamic>
          >(binauthz, (value) => value.toMap()),
      'cluster': cluster,
      'configSync':
          pulumi.Input.mapInputValue<
            ConfigManagementConfigSyncResponseGkehubV1beta,
            Map<String, dynamic>
          >(configSync, (value) => value.toMap()),
      'hierarchyController':
          pulumi.Input.mapInputValue<
            ConfigManagementHierarchyControllerConfigResponseGkehubV1beta,
            Map<String, dynamic>
          >(hierarchyController, (value) => value.toMap()),
      'policyController':
          pulumi.Input.mapInputValue<
            ConfigManagementPolicyControllerResponseGkehubV1beta,
            Map<String, dynamic>
          >(policyController, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binauthz: pulumi.decodeObjectInput(
        map['binauthz'],
        ConfigManagementBinauthzConfigResponseGkehubV1beta.fromMap,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      configSync: pulumi.decodeObjectInput(
        map['configSync'],
        ConfigManagementConfigSyncResponseGkehubV1beta.fromMap,
      ),
      hierarchyController: pulumi.decodeObjectInput(
        map['hierarchyController'],
        ConfigManagementHierarchyControllerConfigResponseGkehubV1beta.fromMap,
      ),
      policyController: pulumi.decodeObjectInput(
        map['policyController'],
        ConfigManagementPolicyControllerResponseGkehubV1beta.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
