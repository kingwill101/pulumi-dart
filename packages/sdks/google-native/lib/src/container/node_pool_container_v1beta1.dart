// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'best_effort_provisioning_container_v1beta1.dart';
import 'max_pods_constraint_container_v1beta1.dart';
import 'node_config_container_v1beta1.dart';
import 'node_management_container_v1beta1.dart';
import 'node_network_config_container_v1beta1.dart';
import 'node_pool_autoscaling_container_v1beta1.dart';
import 'placement_policy_container_v1beta1.dart';
import 'queued_provisioning_container_v1beta1.dart';
import 'status_condition_container_v1beta1.dart';
import 'upgrade_settings_container_v1beta1.dart';

/// NodePool contains the name and configuration for a cluster's node pool. Node pools are a set of nodes (i.e. VM's), with a common configuration and specification, under the control of the cluster master. They may have a set of Kubernetes labels applied to them, which may be used to reference them during pod scheduling. They may also be resized up or down, to accommodate the workload.
class const NodePoolContainerV1beta1({
  /// Autoscaler configuration for this NodePool. Autoscaler is enabled only if a valid configuration is present.
  final pulumi.Input<NodePoolAutoscalingContainerV1beta1?>? autoscaling,

  /// Enable best effort provisioning for nodes
  final pulumi.Input<BestEffortProvisioningContainerV1beta1?>?
  bestEffortProvisioning,

  /// Which conditions caused the current node pool state.
  final pulumi.Input<List<StatusConditionContainerV1beta1>?>? conditions,

  /// The node configuration of the pool.
  final pulumi.Input<NodeConfigContainerV1beta1?>? config,

  /// This checksum is computed by the server based on the value of node pool fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// The initial node count for the pool. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota.
  final pulumi.Input<int?>? initialNodeCount,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes should be located. If this value is unspecified during node pool creation, the [Cluster.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.FIELDS.locations) value will be used, instead. Warning: changing node pool locations will result in nodes being added and/or removed.
  final pulumi.Input<List<String>?>? locations,

  /// NodeManagement configuration for this NodePool.
  final pulumi.Input<NodeManagementContainerV1beta1?>? management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  final pulumi.Input<MaxPodsConstraintContainerV1beta1?>? maxPodsConstraint,

  /// The name of the node pool.
  final pulumi.Input<String?>? name,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  final pulumi.Input<NodeNetworkConfigContainerV1beta1?>? networkConfig,

  /// Specifies the node placement policy.
  final pulumi.Input<PlacementPolicyContainerV1beta1?>? placementPolicy,

  /// Specifies the configuration of queued provisioning.
  final pulumi.Input<QueuedProvisioningContainerV1beta1?>? queuedProvisioning,

  /// Upgrade settings control disruption and speed of the upgrade.
  final pulumi.Input<UpgradeSettingsContainerV1beta1?>? upgradeSettings,

  /// The version of Kubernetes running on this NodePool's nodes. If unspecified, it defaults as described [here](https://cloud.google.com/kubernetes-engine/versioning#specifying_node_version).
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolAutoscalingContainerV1beta1,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bestEffortProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            BestEffortProvisioningContainerV1beta1,
            Map<String, dynamic>
          >(bestEffortProvisioning, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusConditionContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  StatusConditionContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            NodeConfigContainerV1beta1,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'etag': ?etag,
      'initialNodeCount': ?initialNodeCount,
      'locations': ?locations,
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            NodeManagementContainerV1beta1,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            MaxPodsConstraintContainerV1beta1,
            Map<String, dynamic>
          >(maxPodsConstraint, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeNetworkConfigContainerV1beta1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'placementPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementPolicyContainerV1beta1,
            Map<String, dynamic>
          >(placementPolicy, (value) => value.toMap()),
      'queuedProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            QueuedProvisioningContainerV1beta1,
            Map<String, dynamic>
          >(queuedProvisioning, (value) => value.toMap()),
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeSettingsContainerV1beta1,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        NodePoolAutoscalingContainerV1beta1.fromMap,
      ),
      bestEffortProvisioning: pulumi.decodeOptionalObjectInput(
        map['bestEffortProvisioning'],
        BestEffortProvisioningContainerV1beta1.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusConditionContainerV1beta1.fromMap,
        ),
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        NodeConfigContainerV1beta1.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      initialNodeCount: pulumi.decodeOptionalInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        NodeManagementContainerV1beta1.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeOptionalObjectInput(
        map['maxPodsConstraint'],
        MaxPodsConstraintContainerV1beta1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NodeNetworkConfigContainerV1beta1.fromMap,
      ),
      placementPolicy: pulumi.decodeOptionalObjectInput(
        map['placementPolicy'],
        PlacementPolicyContainerV1beta1.fromMap,
      ),
      queuedProvisioning: pulumi.decodeOptionalObjectInput(
        map['queuedProvisioning'],
        QueuedProvisioningContainerV1beta1.fromMap,
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        UpgradeSettingsContainerV1beta1.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
