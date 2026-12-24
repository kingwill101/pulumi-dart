// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'best_effort_provisioning_response.dart';
import 'max_pods_constraint_response.dart';
import 'node_config_response.dart';
import 'node_management_response.dart';
import 'node_network_config_response.dart';
import 'node_pool_autoscaling_response.dart';
import 'placement_policy_response.dart';
import 'queued_provisioning_response.dart';
import 'status_condition_response.dart';
import 'update_info_response.dart';
import 'upgrade_settings_response.dart';

/// NodePool contains the name and configuration for a cluster's node pool. Node pools are a set of nodes (i.e. VM's), with a common configuration and specification, under the control of the cluster master. They may have a set of Kubernetes labels applied to them, which may be used to reference them during pod scheduling. They may also be resized up or down, to accommodate the workload.
class const NodePoolResponse({
  /// Autoscaler configuration for this NodePool. Autoscaler is enabled only if a valid configuration is present.
  required final pulumi.Input<NodePoolAutoscalingResponse> autoscaling,

  /// Enable best effort provisioning for nodes
  required final pulumi.Input<BestEffortProvisioningResponse>
  bestEffortProvisioning,

  /// Which conditions caused the current node pool state.
  required final pulumi.Input<List<StatusConditionResponse>> conditions,

  /// The node configuration of the pool.
  required final pulumi.Input<NodeConfigResponse> config,

  /// This checksum is computed by the server based on the value of node pool fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  required final pulumi.Input<String> etag,

  /// The initial node count for the pool. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota.
  required final pulumi.Input<int> initialNodeCount,

  /// [Output only] The resource URLs of the [managed instance groups](https://cloud.google.com/compute/docs/instance-groups/creating-groups-of-managed-instances) associated with this node pool. During the node pool blue-green upgrade operation, the URLs contain both blue and green resources.
  required final pulumi.Input<List<String>> instanceGroupUrls,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes should be located. If this value is unspecified during node pool creation, the [Cluster.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.FIELDS.locations) value will be used, instead. Warning: changing node pool locations will result in nodes being added and/or removed.
  required final pulumi.Input<List<String>> locations,

  /// NodeManagement configuration for this NodePool.
  required final pulumi.Input<NodeManagementResponse> management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  required final pulumi.Input<MaxPodsConstraintResponse> maxPodsConstraint,

  /// The name of the node pool.
  required final pulumi.Input<String> name,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  required final pulumi.Input<NodeNetworkConfigResponse> networkConfig,

  /// Specifies the node placement policy.
  required final pulumi.Input<PlacementPolicyResponse> placementPolicy,

  /// [Output only] The pod CIDR block size per node in this node pool.
  required final pulumi.Input<int> podIpv4CidrSize,

  /// Specifies the configuration of queued provisioning.
  required final pulumi.Input<QueuedProvisioningResponse> queuedProvisioning,

  /// [Output only] Server-defined URL for the resource.
  required final pulumi.Input<String> selfLink,

  /// [Output only] The status of the nodes in this pool instance.
  required final pulumi.Input<String> status,

  /// [Output only] Deprecated. Use conditions instead. Additional information about the current status of this node pool instance, if available.
  required final pulumi.Input<String> statusMessage,

  /// [Output only] Update info contains relevant information during a node pool update.
  required final pulumi.Input<UpdateInfoResponse> updateInfo,

  /// Upgrade settings control disruption and speed of the upgrade.
  required final pulumi.Input<UpgradeSettingsResponse> upgradeSettings,

  /// The version of Kubernetes running on this NodePool's nodes. If unspecified, it defaults as described [here](https://cloud.google.com/kubernetes-engine/versioning#specifying_node_version).
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          pulumi.Input.mapInputValue<
            NodePoolAutoscalingResponse,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bestEffortProvisioning':
          pulumi.Input.mapInputValue<
            BestEffortProvisioningResponse,
            Map<String, dynamic>
          >(bestEffortProvisioning, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            List<StatusConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  StatusConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'config':
          pulumi.Input.mapInputValue<NodeConfigResponse, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'etag': etag,
      'initialNodeCount': initialNodeCount,
      'instanceGroupUrls': instanceGroupUrls,
      'locations': locations,
      'management':
          pulumi.Input.mapInputValue<
            NodeManagementResponse,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsConstraint':
          pulumi.Input.mapInputValue<
            MaxPodsConstraintResponse,
            Map<String, dynamic>
          >(maxPodsConstraint, (value) => value.toMap()),
      'name': name,
      'networkConfig':
          pulumi.Input.mapInputValue<
            NodeNetworkConfigResponse,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'placementPolicy':
          pulumi.Input.mapInputValue<
            PlacementPolicyResponse,
            Map<String, dynamic>
          >(placementPolicy, (value) => value.toMap()),
      'podIpv4CidrSize': podIpv4CidrSize,
      'queuedProvisioning':
          pulumi.Input.mapInputValue<
            QueuedProvisioningResponse,
            Map<String, dynamic>
          >(queuedProvisioning, (value) => value.toMap()),
      'selfLink': selfLink,
      'status': status,
      'statusMessage': statusMessage,
      'updateInfo':
          pulumi.Input.mapInputValue<UpdateInfoResponse, Map<String, dynamic>>(
            updateInfo,
            (value) => value.toMap(),
          ),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            UpgradeSettingsResponse,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeObjectInput(
        map['autoscaling'],
        NodePoolAutoscalingResponse.fromMap,
      ),
      bestEffortProvisioning: pulumi.decodeObjectInput(
        map['bestEffortProvisioning'],
        BestEffortProvisioningResponse.fromMap,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, StatusConditionResponse.fromMap),
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        NodeConfigResponse.fromMap,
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
        NodeManagementResponse.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeObjectInput(
        map['maxPodsConstraint'],
        MaxPodsConstraintResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NodeNetworkConfigResponse.fromMap,
      ),
      placementPolicy: pulumi.decodeObjectInput(
        map['placementPolicy'],
        PlacementPolicyResponse.fromMap,
      ),
      podIpv4CidrSize: pulumi.decodeInput(
        map['podIpv4CidrSize'],
        pulumi.decodeInt,
      ),
      queuedProvisioning: pulumi.decodeObjectInput(
        map['queuedProvisioning'],
        QueuedProvisioningResponse.fromMap,
      ),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      updateInfo: pulumi.decodeObjectInput(
        map['updateInfo'],
        UpdateInfoResponse.fromMap,
      ),
      upgradeSettings: pulumi.decodeObjectInput(
        map['upgradeSettings'],
        UpgradeSettingsResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
