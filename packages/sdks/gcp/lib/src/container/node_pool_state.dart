// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_autoscaling.dart';
import 'node_pool_best_effort_provisioning.dart';
import 'node_pool_maintenance_policy.dart';
import 'node_pool_management.dart';
import 'node_pool_network_config.dart';
import 'node_pool_node_config.dart';
import 'node_pool_node_drain_config.dart';
import 'node_pool_placement_policy.dart';
import 'node_pool_queued_provisioning.dart';
import 'node_pool_upgrade_settings.dart';

/// Input properties used for looking up and filtering NodePool resources.
class const NodePoolState({
  /// Configuration required by cluster autoscaler to adjust
  /// the size of the node pool to the current cluster usage. Structure is documented below.
  final pulumi.Input<NodePoolAutoscaling?>? autoscaling,

  /// Best-effort provisioning allows node pool creations to automatically ignore stockout errors once the minimum number of nodes have been provisioned. Structure is documented below.
  ///
  /// &lt;a name="nestedAutoscaling"&gt;&lt;/a&gt;The `autoscaling` block supports (either total or per zone limits are required):
  final pulumi.Input<NodePoolBestEffortProvisioning?>? bestEffortProvisioning,

  /// The cluster to create the node pool for. Cluster must be present in `location` provided for clusters. May be specified in the format `projects/{{project}}/locations/{{location}}/clusters/{{cluster}}` or as just the name of the cluster.
  ///
  /// - - -
  final pulumi.Input<String?>? cluster,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether to ignore external changes (drift) to the node count (e.g. from GKE autoscaling). Setting this to `true` skips querying Compute Engine Instance Group Managers (IGMs) to determine the current node count on read, which can save API quota and speed up plans on large clusters. Unlike Terraform core's `lifecycle { ignoreChanges = [nodeCount] }`, this allows configuration-driven scaling updates in your HCL while still ignoring runtime autoscaling drift.
  final pulumi.Input<bool?>? ignoreNodeCountChanges,

  /// The initial number of nodes for the pool. In
  /// regional or multi-zonal clusters, this is the number of nodes per zone. Changing
  /// this will force recreation of the resource. WARNING: Resizing your node pool manually
  /// may change this value in your existing cluster, which will trigger destruction
  /// and recreation on the next provider run (to rectify the discrepancy).  If you don't
  /// need this value, don't set it.  If you do need it, you can use a lifecycle block to
  /// ignore subsequent changes to this field.
  final pulumi.Input<int?>? initialNodeCount,

  /// The resource URLs of the managed instance groups associated with this node pool.
  final pulumi.Input<List<String>?>? instanceGroupUrls,

  /// The location (region or zone) of the cluster.
  ///
  /// - - -
  final pulumi.Input<String?>? location,

  /// The maintenance policy of the pool. Structure is documented below.
  final pulumi.Input<List<NodePoolMaintenancePolicy>?>? maintenancePolicies,

  /// List of instance group URLs which have been assigned to this node pool.
  final pulumi.Input<List<String>?>? managedInstanceGroupUrls,

  /// Node management configuration, wherein auto-repair and
  /// auto-upgrade is configured. Structure is documented below.
  final pulumi.Input<NodePoolManagement?>? management,

  /// The maximum number of pods per node in this node pool.
  /// Note that this does not work on node pools which are "route-based" - that is, node
  /// pools belonging to clusters that do not have IP Aliasing enabled.
  /// See the [official documentation](https://cloud.google.com/kubernetes-engine/docs/how-to/flexible-pod-cidr)
  /// for more information.
  final pulumi.Input<int?>? maxPodsPerNode,

  /// The name of the node pool. If left blank, the provider will
  /// auto-generate a unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique name for the node pool beginning
  /// with the specified prefix. Conflicts with `name`. Max length is 31 characters.
  /// Prefixes with lengths longer than 14 characters will use a shortened
  /// UUID that will be more prone to collisions.
  ///
  /// Resulting name for a `namePrefix` &lt;= 14 characters:
  /// `namePrefix` + YYYYmmddHHSSssss + 8 digit incremental counter
  /// Resulting name for a `namePrefix` 15 - 31 characters:
  /// `namePrefix` + 9 random lowercase alphanumeric characters
  final pulumi.Input<String?>? namePrefix,

  /// The network configuration of the pool. Such as
  /// configuration for [Adding Pod IP address ranges](https://cloud.google.com/kubernetes-engine/docs/how-to/multi-pod-cidr)) to the node pool. Or enabling private nodes. Structure is
  /// documented below
  final pulumi.Input<NodePoolNetworkConfig?>? networkConfig,

  /// Parameters used in creating the node pool. Structure is documented below. See gcp.container.Cluster for exact schema.
  final pulumi.Input<NodePoolNodeConfig?>? nodeConfig,

  /// The number of nodes per instance group. This field can be used to
  /// update the number of nodes per instance group but should not be used alongside `autoscaling`.
  final pulumi.Input<int?>? nodeCount,

  /// The node drain configuration of the pool. Structure is documented below.
  final pulumi.Input<List<NodePoolNodeDrainConfig>?>? nodeDrainConfigs,

  /// The list of zones in which the node pool's nodes should be located. Nodes must
  /// be in the region of their regional cluster or in the same region as their
  /// cluster's zone for zonal clusters. If unspecified, the cluster-level
  /// `nodeLocations` will be used.
  ///
  /// &gt; Note: `nodeLocations` will not revert to the cluster's default set of zones
  /// upon being unset. You must manually reconcile the list of zones with your
  /// cluster.
  final pulumi.Input<List<String>?>? nodeLocations,
  final pulumi.Input<String?>? operation,

  /// Specifies a custom placement policy for the
  /// nodes.
  final pulumi.Input<NodePoolPlacementPolicy?>? placementPolicy,

  /// The ID of the project in which to create the node pool. If blank,
  /// the provider-configured project will be used.
  final pulumi.Input<String?>? project,

  /// Specifies node pool-level settings of queued provisioning.
  /// Structure is documented below.
  final pulumi.Input<NodePoolQueuedProvisioning?>? queuedProvisioning,

  /// Specify node upgrade settings to change how GKE upgrades nodes.
  /// The maximum number of nodes upgraded simultaneously is limited to 20. Structure is documented below.
  final pulumi.Input<NodePoolUpgradeSettings?>? upgradeSettings,

  /// The Kubernetes version for the nodes in this pool. Note that if this field
  /// and `autoUpgrade` are both specified, they will fight each other for what the node version should
  /// be, so setting both is highly discouraged. While a fuzzy version can be specified, it's
  /// recommended that you specify explicit versions as the provider will see spurious diffs
  /// when fuzzy versions are used. See the `gcp.container.getEngineVersions` data source's
  /// `versionPrefix` field to approximate fuzzy versions in a provider-compatible way.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bestEffortProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolBestEffortProvisioning,
            Map<String, dynamic>
          >(bestEffortProvisioning, (value) => value.toMap()),
      'cluster': ?cluster,
      'deletionPolicy': ?deletionPolicy,
      'ignoreNodeCountChanges': ?ignoreNodeCountChanges,
      'initialNodeCount': ?initialNodeCount,
      'instanceGroupUrls': ?instanceGroupUrls,
      'location': ?location,
      'maintenancePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolMaintenancePolicy>,
            List<Map<String, dynamic>>
          >(
            maintenancePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolMaintenancePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedInstanceGroupUrls': ?managedInstanceGroupUrls,
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsPerNode': ?maxPodsPerNode,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'nodeCount': ?nodeCount,
      'nodeDrainConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolNodeDrainConfig>,
            List<Map<String, dynamic>>
          >(
            nodeDrainConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeDrainConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeLocations': ?nodeLocations,
      'operation': ?operation,
      'placementPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolPlacementPolicy,
            Map<String, dynamic>
          >(placementPolicy, (value) => value.toMap()),
      'project': ?project,
      'queuedProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolQueuedProvisioning,
            Map<String, dynamic>
          >(queuedProvisioning, (value) => value.toMap()),
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolUpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        NodePoolAutoscaling.fromMap,
      ),
      bestEffortProvisioning: pulumi.decodeOptionalObjectInput(
        map['bestEffortProvisioning'],
        NodePoolBestEffortProvisioning.fromMap,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      ignoreNodeCountChanges: pulumi.decodeOptionalInput(
        map['ignoreNodeCountChanges'],
        pulumi.decodeBool,
      ),
      initialNodeCount: pulumi.decodeOptionalInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeOptionalInput(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenancePolicies: pulumi.decodeOptionalInput(
        map['maintenancePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, NodePoolMaintenancePolicy.fromMap),
      ),
      managedInstanceGroupUrls: pulumi.decodeOptionalInput(
        map['managedInstanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        NodePoolManagement.fromMap,
      ),
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NodePoolNetworkConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        NodePoolNodeConfig.fromMap,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeDrainConfigs: pulumi.decodeOptionalInput(
        map['nodeDrainConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, NodePoolNodeDrainConfig.fromMap),
      ),
      nodeLocations: pulumi.decodeOptionalInput(
        map['nodeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      placementPolicy: pulumi.decodeOptionalObjectInput(
        map['placementPolicy'],
        NodePoolPlacementPolicy.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuedProvisioning: pulumi.decodeOptionalObjectInput(
        map['queuedProvisioning'],
        NodePoolQueuedProvisioning.fromMap,
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        NodePoolUpgradeSettings.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
