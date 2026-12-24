// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_config_sync_response.dart';
import 'config_management_hierarchy_controller_config_response.dart';
import 'config_management_policy_controller_response.dart';

/// **Anthos Config Management**: Configuration for a single cluster. Intended to parallel the ConfigManagement CR.
class const ConfigManagementMembershipSpecResponse({
  /// The user-specified cluster name used by Config Sync cluster-name-selector annotation or ClusterSelector, for applying configs to only a subset of clusters. Omit this field if the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector. Set this field if a name different from the cluster's fleet membership name is used by Config Sync cluster-name-selector annotation or ClusterSelector.
  required final pulumi.Input<String> cluster,

  /// Config Sync configuration for the cluster.
  required final pulumi.Input<ConfigManagementConfigSyncResponse> configSync,

  /// Hierarchy Controller configuration for the cluster.
  required final pulumi.Input<ConfigManagementHierarchyControllerConfigResponse>
  hierarchyController,

  /// Policy Controller configuration for the cluster.
  required final pulumi.Input<ConfigManagementPolicyControllerResponse>
  policyController,

  /// Version of ACM installed.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'configSync':
          pulumi.Input.mapInputValue<
            ConfigManagementConfigSyncResponse,
            Map<String, dynamic>
          >(configSync, (value) => value.toMap()),
      'hierarchyController':
          pulumi.Input.mapInputValue<
            ConfigManagementHierarchyControllerConfigResponse,
            Map<String, dynamic>
          >(hierarchyController, (value) => value.toMap()),
      'policyController':
          pulumi.Input.mapInputValue<
            ConfigManagementPolicyControllerResponse,
            Map<String, dynamic>
          >(policyController, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      configSync: pulumi.decodeObjectInput(
        map['configSync'],
        ConfigManagementConfigSyncResponse.fromMap,
      ),
      hierarchyController: pulumi.decodeObjectInput(
        map['hierarchyController'],
        ConfigManagementHierarchyControllerConfigResponse.fromMap,
      ),
      policyController: pulumi.decodeObjectInput(
        map['policyController'],
        ConfigManagementPolicyControllerResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
