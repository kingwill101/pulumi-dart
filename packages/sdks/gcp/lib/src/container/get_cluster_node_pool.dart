// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_autoscaling.dart';
import 'get_cluster_node_pool_best_effort_provisioning.dart';
import 'get_cluster_node_pool_maintenance_policy.dart';
import 'get_cluster_node_pool_management.dart';
import 'get_cluster_node_pool_network_config.dart';
import 'get_cluster_node_pool_node_config.dart';
import 'get_cluster_node_pool_node_drain_config.dart';
import 'get_cluster_node_pool_placement_policy.dart';
import 'get_cluster_node_pool_queued_provisioning.dart';
import 'get_cluster_node_pool_upgrade_setting.dart';

class const GetClusterNodePool({
  /// Configuration required by cluster autoscaler to adjust the size of the node pool to the current cluster usage.
  required final pulumi.Input<List<GetClusterNodePoolAutoscaling>> autoscalings,

  /// Specifies the configuration for best effort provisioning.
  required final pulumi.Input<List<GetClusterNodePoolBestEffortProvisioning>>
  bestEffortProvisionings,

  /// When true, the provider ignores external changes (drift) to the node count by skipping GCE API queries to the Instance Group Managers. This is a performance optimization for large clusters that saves API quota. Setting this to true will result in missing managedInstanceGroupUrls in the state.
  required final pulumi.Input<bool> ignoreNodeCountChanges,

  /// The initial number of nodes for the pool. In regional or multi-zonal clusters, this is the number of nodes per zone. Changing this will force recreation of the resource.
  required final pulumi.Input<int> initialNodeCount,

  /// The resource URLs of the managed instance groups associated with this node pool.
  required final pulumi.Input<List<String>> instanceGroupUrls,

  /// Maintenance policy for this NodePool.
  required final pulumi.Input<List<GetClusterNodePoolMaintenancePolicy>>
  maintenancePolicies,

  /// List of instance group URLs which have been assigned to this node pool.
  required final pulumi.Input<List<String>> managedInstanceGroupUrls,

  /// Node management configuration, wherein auto-repair and auto-upgrade is configured.
  required final pulumi.Input<List<GetClusterNodePoolManagement>> managements,

  /// The maximum number of pods per node in this node pool. Note that this does not work on node pools which are "route-based" - that is, node pools belonging to clusters that do not have IP Aliasing enabled.
  required final pulumi.Input<int> maxPodsPerNode,

  /// The name of the cluster.
  required final pulumi.Input<String> name,

  /// Creates a unique name for the node pool beginning with the specified prefix. Conflicts with name. Max length is 31 characters. Prefixes with lengths longer than 14 characters will use a shortened UUID that will be more prone to collisions.
  required final pulumi.Input<String> namePrefix,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  required final pulumi.Input<List<GetClusterNodePoolNetworkConfig>>
  networkConfigs,

  /// The configuration of the nodepool
  required final pulumi.Input<List<GetClusterNodePoolNodeConfig>> nodeConfigs,

  /// The number of nodes per instance group. This field can be used to update the number of nodes per instance group but should not be used alongside autoscaling.
  required final pulumi.Input<int> nodeCount,

  /// Node drain configuration for this NodePool.
  required final pulumi.Input<List<GetClusterNodePoolNodeDrainConfig>>
  nodeDrainConfigs,

  /// The list of zones in which the node pool's nodes should be located. Nodes must be in the region of their regional cluster or in the same region as their cluster's zone for zonal clusters. If unspecified, the cluster-level nodeLocations will be used.
  required final pulumi.Input<List<String>> nodeLocations,

  /// Specifies the node placement policy
  required final pulumi.Input<List<GetClusterNodePoolPlacementPolicy>>
  placementPolicies,

  /// Specifies the configuration of queued provisioning
  required final pulumi.Input<List<GetClusterNodePoolQueuedProvisioning>>
  queuedProvisionings,

  /// Specify node upgrade settings to change how many nodes GKE attempts to upgrade at once. The number of nodes upgraded simultaneously is the sum of maxSurge and max_unavailable. The maximum number of nodes upgraded simultaneously is limited to 20.
  required final pulumi.Input<List<GetClusterNodePoolUpgradeSetting>>
  upgradeSettings,

  /// The Kubernetes version for the nodes in this pool. Note that if this field and autoUpgrade are both specified, they will fight each other for what the node version should be, so setting both is highly discouraged. While a fuzzy version can be specified, it's recommended that you specify explicit versions as Terraform will see spurious diffs when fuzzy versions are used. See the gcp.container.getEngineVersions data source's versionPrefix field to approximate fuzzy versions in a Terraform-compatible way.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolAutoscaling>,
            List<Map<String, dynamic>>
          >(
            autoscalings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolAutoscaling,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bestEffortProvisionings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolBestEffortProvisioning>,
            List<Map<String, dynamic>>
          >(
            bestEffortProvisionings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolBestEffortProvisioning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreNodeCountChanges': ignoreNodeCountChanges,
      'initialNodeCount': initialNodeCount,
      'instanceGroupUrls': instanceGroupUrls,
      'maintenancePolicies':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolMaintenancePolicy>,
            List<Map<String, dynamic>>
          >(
            maintenancePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolMaintenancePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedInstanceGroupUrls': managedInstanceGroupUrls,
      'managements':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxPodsPerNode': maxPodsPerNode,
      'name': name,
      'namePrefix': namePrefix,
      'networkConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfig>,
            List<Map<String, dynamic>>
          >(
            nodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeCount': nodeCount,
      'nodeDrainConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeDrainConfig>,
            List<Map<String, dynamic>>
          >(
            nodeDrainConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeDrainConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeLocations': nodeLocations,
      'placementPolicies':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolPlacementPolicy>,
            List<Map<String, dynamic>>
          >(
            placementPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolPlacementPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queuedProvisionings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolQueuedProvisioning>,
            List<Map<String, dynamic>>
          >(
            queuedProvisionings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolQueuedProvisioning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolUpgradeSetting>,
            List<Map<String, dynamic>>
          >(
            upgradeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolUpgradeSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalings: pulumi.decodeInput(
        map['autoscalings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoscaling.fromMap,
        ),
      ),
      bestEffortProvisionings: pulumi.decodeInput(
        map['bestEffortProvisionings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolBestEffortProvisioning.fromMap,
        ),
      ),
      ignoreNodeCountChanges: pulumi.decodeInput(
        map['ignoreNodeCountChanges'],
        pulumi.decodeBool,
      ),
      initialNodeCount: pulumi.decodeInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeInput(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maintenancePolicies: pulumi.decodeInput(
        map['maintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolMaintenancePolicy.fromMap,
        ),
      ),
      managedInstanceGroupUrls: pulumi.decodeInput(
        map['managedInstanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managements: pulumi.decodeInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolManagement.fromMap,
        ),
      ),
      maxPodsPerNode: pulumi.decodeInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeInput(map['namePrefix'], pulumi.decodeString),
      networkConfigs: pulumi.decodeInput(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNetworkConfig.fromMap,
        ),
      ),
      nodeConfigs: pulumi.decodeInput(
        map['nodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfig.fromMap,
        ),
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodeDrainConfigs: pulumi.decodeInput(
        map['nodeDrainConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeDrainConfig.fromMap,
        ),
      ),
      nodeLocations: pulumi.decodeInput(
        map['nodeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      placementPolicies: pulumi.decodeInput(
        map['placementPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolPlacementPolicy.fromMap,
        ),
      ),
      queuedProvisionings: pulumi.decodeInput(
        map['queuedProvisionings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolQueuedProvisioning.fromMap,
        ),
      ),
      upgradeSettings: pulumi.decodeInput(
        map['upgradeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolUpgradeSetting.fromMap,
        ),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
