// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'best_effort_provisioning.dart';
import 'max_pods_constraint.dart';
import 'node_config.dart';
import 'node_management.dart';
import 'node_network_config.dart';
import 'node_pool_autoscaling.dart';
import 'placement_policy.dart';
import 'queued_provisioning.dart';
import 'status_condition.dart';
import 'upgrade_settings.dart';

/// {@template pulumi_container_v1_node_pool_args_doc}
/// The set of arguments for NodePool.
/// {@endtemplate}
/// {@macro pulumi_container_v1_node_pool_args_doc}
class const NodePoolArgs({
  /// Autoscaler configuration for this NodePool. Autoscaler is enabled only if a valid configuration is present.
  final pulumi.Input<NodePoolAutoscaling?>? autoscaling,

  /// Enable best effort provisioning for nodes
  final pulumi.Input<BestEffortProvisioning?>? bestEffortProvisioning,

  /// Deprecated. The name of the cluster. This field has been deprecated and replaced by the parent field.
  required final pulumi.Input<String> clusterId,

  /// Which conditions caused the current node pool state.
  final pulumi.Input<List<StatusCondition>?>? conditions,

  /// The node configuration of the pool.
  final pulumi.Input<NodeConfig?>? config,

  /// This checksum is computed by the server based on the value of node pool fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// The initial node count for the pool. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota.
  final pulumi.Input<int?>? initialNodeCount,
  final pulumi.Input<String?>? location,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes should be located. If this value is unspecified during node pool creation, the [Cluster.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.FIELDS.locations) value will be used, instead. Warning: changing node pool locations will result in nodes being added and/or removed.
  final pulumi.Input<List<String>?>? locations,

  /// NodeManagement configuration for this NodePool.
  final pulumi.Input<NodeManagement?>? management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  final pulumi.Input<MaxPodsConstraint?>? maxPodsConstraint,

  /// The name of the node pool.
  final pulumi.Input<String?>? name,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  final pulumi.Input<NodeNetworkConfig?>? networkConfig,

  /// The parent (project, location, cluster name) where the node pool will be created. Specified in the format `projects/*/locations/*/clusters/*`.
  final pulumi.Input<String?>? parent,

  /// Specifies the node placement policy.
  final pulumi.Input<PlacementPolicy?>? placementPolicy,

  /// Deprecated. The Google Developers Console [project ID or project number](https://cloud.google.com/resource-manager/docs/creating-managing-projects). This field has been deprecated and replaced by the parent field.
  final pulumi.Input<String?>? project,

  /// Specifies the configuration of queued provisioning.
  final pulumi.Input<QueuedProvisioning?>? queuedProvisioning,

  /// Upgrade settings control disruption and speed of the upgrade.
  final pulumi.Input<UpgradeSettings?>? upgradeSettings,

  /// The version of Kubernetes running on this NodePool's nodes. If unspecified, it defaults as described [here](https://cloud.google.com/kubernetes-engine/versioning#specifying_node_version).
  final pulumi.Input<String?>? version,

  /// Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.com/compute/docs/zones#available) in which the cluster resides. This field has been deprecated and replaced by the parent field.
  final pulumi.Input<String?>? zone,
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
            BestEffortProvisioning,
            Map<String, dynamic>
          >(bestEffortProvisioning, (value) => value.toMap()),
      'clusterId': clusterId,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<StatusCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'config':
          ?pulumi.Input.mapOptionalInputValue<NodeConfig, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'etag': ?etag,
      'initialNodeCount': ?initialNodeCount,
      'location': ?location,
      'locations': ?locations,
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            NodeManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            MaxPodsConstraint,
            Map<String, dynamic>
          >(maxPodsConstraint, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'parent': ?parent,
      'placementPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementPolicy,
            Map<String, dynamic>
          >(placementPolicy, (value) => value.toMap()),
      'project': ?project,
      'queuedProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            QueuedProvisioning,
            Map<String, dynamic>
          >(queuedProvisioning, (value) => value.toMap()),
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'version': ?version,
      'zone': ?zone,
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
        BestEffortProvisioning.fromMap,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, StatusCondition.fromMap),
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        NodeConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      initialNodeCount: pulumi.decodeOptionalInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        NodeManagement.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeOptionalObjectInput(
        map['maxPodsConstraint'],
        MaxPodsConstraint.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NodeNetworkConfig.fromMap,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      placementPolicy: pulumi.decodeOptionalObjectInput(
        map['placementPolicy'],
        PlacementPolicy.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuedProvisioning: pulumi.decodeOptionalObjectInput(
        map['queuedProvisioning'],
        QueuedProvisioning.fromMap,
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        UpgradeSettings.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
