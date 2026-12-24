// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'best_effort_provisioning_response_container_v1beta1.dart';
import 'max_pods_constraint_response_container_v1beta1.dart';
import 'node_config_response_container_v1beta1.dart';
import 'node_management_response_container_v1beta1.dart';
import 'node_network_config_response_container_v1beta1.dart';
import 'node_pool_autoscaling_response_container_v1beta1.dart';
import 'placement_policy_response_container_v1beta1.dart';
import 'queued_provisioning_response_container_v1beta1.dart';
import 'status_condition_response_container_v1beta1.dart';
import 'update_info_response_container_v1beta1.dart';
import 'upgrade_settings_response_container_v1beta1.dart';

/// NodePool contains the name and configuration for a cluster's node pool. Node pools are a set of nodes (i.e. VM's), with a common configuration and specification, under the control of the cluster master. They may have a set of Kubernetes labels applied to them, which may be used to reference them during pod scheduling. They may also be resized up or down, to accommodate the workload.
class const NodePoolResponseContainerV1beta1({
  /// Autoscaler configuration for this NodePool. Autoscaler is enabled only if a valid configuration is present.
  required final pulumi.Input<NodePoolAutoscalingResponseContainerV1beta1>
  autoscaling,

  /// Enable best effort provisioning for nodes
  required final pulumi.Input<BestEffortProvisioningResponseContainerV1beta1>
  bestEffortProvisioning,

  /// Which conditions caused the current node pool state.
  required final pulumi.Input<List<StatusConditionResponseContainerV1beta1>>
  conditions,

  /// The node configuration of the pool.
  required final pulumi.Input<NodeConfigResponseContainerV1beta1> config,

  /// This checksum is computed by the server based on the value of node pool fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  required final pulumi.Input<String> etag,

  /// The initial node count for the pool. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota.
  required final pulumi.Input<int> initialNodeCount,

  /// [Output only] The resource URLs of the [managed instance groups](https://cloud.google.com/compute/docs/instance-groups/creating-groups-of-managed-instances) associated with this node pool. During the node pool blue-green upgrade operation, the URLs contain both blue and green resources.
  required final pulumi.Input<List<String>> instanceGroupUrls,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes should be located. If this value is unspecified during node pool creation, the [Cluster.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.FIELDS.locations) value will be used, instead. Warning: changing node pool locations will result in nodes being added and/or removed.
  required final pulumi.Input<List<String>> locations,

  /// NodeManagement configuration for this NodePool.
  required final pulumi.Input<NodeManagementResponseContainerV1beta1>
  management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  required final pulumi.Input<MaxPodsConstraintResponseContainerV1beta1>
  maxPodsConstraint,

  /// The name of the node pool.
  required final pulumi.Input<String> name,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  required final pulumi.Input<NodeNetworkConfigResponseContainerV1beta1>
  networkConfig,

  /// Specifies the node placement policy.
  required final pulumi.Input<PlacementPolicyResponseContainerV1beta1>
  placementPolicy,

  /// [Output only] The pod CIDR block size per node in this node pool.
  required final pulumi.Input<int> podIpv4CidrSize,

  /// Specifies the configuration of queued provisioning.
  required final pulumi.Input<QueuedProvisioningResponseContainerV1beta1>
  queuedProvisioning,

  /// [Output only] Server-defined URL for the resource.
  required final pulumi.Input<String> selfLink,

  /// [Output only] The status of the nodes in this pool instance.
  required final pulumi.Input<String> status,

  /// [Output only] Deprecated. Use conditions instead. Additional information about the current status of this node pool instance, if available.
  required final pulumi.Input<String> statusMessage,

  /// [Output only] Update info contains relevant information during a node pool update.
  required final pulumi.Input<UpdateInfoResponseContainerV1beta1> updateInfo,

  /// Upgrade settings control disruption and speed of the upgrade.
  required final pulumi.Input<UpgradeSettingsResponseContainerV1beta1>
  upgradeSettings,

  /// The version of Kubernetes running on this NodePool's nodes. If unspecified, it defaults as described [here](https://cloud.google.com/kubernetes-engine/versioning#specifying_node_version).
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          pulumi.Input.mapInputValue<
            NodePoolAutoscalingResponseContainerV1beta1,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bestEffortProvisioning':
          pulumi.Input.mapInputValue<
            BestEffortProvisioningResponseContainerV1beta1,
            Map<String, dynamic>
          >(bestEffortProvisioning, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            List<StatusConditionResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  StatusConditionResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'config':
          pulumi.Input.mapInputValue<
            NodeConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'etag': etag,
      'initialNodeCount': initialNodeCount,
      'instanceGroupUrls': instanceGroupUrls,
      'locations': locations,
      'management':
          pulumi.Input.mapInputValue<
            NodeManagementResponseContainerV1beta1,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsConstraint':
          pulumi.Input.mapInputValue<
            MaxPodsConstraintResponseContainerV1beta1,
            Map<String, dynamic>
          >(maxPodsConstraint, (value) => value.toMap()),
      'name': name,
      'networkConfig':
          pulumi.Input.mapInputValue<
            NodeNetworkConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'placementPolicy':
          pulumi.Input.mapInputValue<
            PlacementPolicyResponseContainerV1beta1,
            Map<String, dynamic>
          >(placementPolicy, (value) => value.toMap()),
      'podIpv4CidrSize': podIpv4CidrSize,
      'queuedProvisioning':
          pulumi.Input.mapInputValue<
            QueuedProvisioningResponseContainerV1beta1,
            Map<String, dynamic>
          >(queuedProvisioning, (value) => value.toMap()),
      'selfLink': selfLink,
      'status': status,
      'statusMessage': statusMessage,
      'updateInfo':
          pulumi.Input.mapInputValue<
            UpdateInfoResponseContainerV1beta1,
            Map<String, dynamic>
          >(updateInfo, (value) => value.toMap()),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            UpgradeSettingsResponseContainerV1beta1,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeObjectInput(
        map['autoscaling'],
        NodePoolAutoscalingResponseContainerV1beta1.fromMap,
      ),
      bestEffortProvisioning: pulumi.decodeObjectInput(
        map['bestEffortProvisioning'],
        BestEffortProvisioningResponseContainerV1beta1.fromMap,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusConditionResponseContainerV1beta1.fromMap,
        ),
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        NodeConfigResponseContainerV1beta1.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      initialNodeCount: pulumi.decodeInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeInput(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      management: pulumi.decodeObjectInput(
        map['management'],
        NodeManagementResponseContainerV1beta1.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeObjectInput(
        map['maxPodsConstraint'],
        MaxPodsConstraintResponseContainerV1beta1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NodeNetworkConfigResponseContainerV1beta1.fromMap,
      ),
      placementPolicy: pulumi.decodeObjectInput(
        map['placementPolicy'],
        PlacementPolicyResponseContainerV1beta1.fromMap,
      ),
      podIpv4CidrSize: pulumi.decodeInput(
        map['podIpv4CidrSize'],
        pulumi.decodeInt,
      ),
      queuedProvisioning: pulumi.decodeObjectInput(
        map['queuedProvisioning'],
        QueuedProvisioningResponseContainerV1beta1.fromMap,
      ),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      updateInfo: pulumi.decodeObjectInput(
        map['updateInfo'],
        UpdateInfoResponseContainerV1beta1.fromMap,
      ),
      upgradeSettings: pulumi.decodeObjectInput(
        map['upgradeSettings'],
        UpgradeSettingsResponseContainerV1beta1.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
