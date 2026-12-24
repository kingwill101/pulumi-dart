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

/// Result data returned by getNodePool.
class const GetNodePoolContainerV1beta1Result({
  /// Autoscaler configuration for this NodePool. Autoscaler is enabled only if a valid configuration is present.
  final NodePoolAutoscalingResponseContainerV1beta1? autoscaling,

  /// Enable best effort provisioning for nodes
  final BestEffortProvisioningResponseContainerV1beta1? bestEffortProvisioning,

  /// Which conditions caused the current node pool state.
  final List<StatusConditionResponseContainerV1beta1>? conditions,

  /// The node configuration of the pool.
  final NodeConfigResponseContainerV1beta1? config,

  /// This checksum is computed by the server based on the value of node pool fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// The initial node count for the pool. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota.
  final int? initialNodeCount,

  /// [Output only] The resource URLs of the [managed instance groups](https://cloud.google.com/compute/docs/instance-groups/creating-groups-of-managed-instances) associated with this node pool. During the node pool blue-green upgrade operation, the URLs contain both blue and green resources.
  final List<String>? instanceGroupUrls,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes should be located. If this value is unspecified during node pool creation, the [Cluster.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.FIELDS.locations) value will be used, instead. Warning: changing node pool locations will result in nodes being added and/or removed.
  final List<String>? locations,

  /// NodeManagement configuration for this NodePool.
  final NodeManagementResponseContainerV1beta1? management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  final MaxPodsConstraintResponseContainerV1beta1? maxPodsConstraint,

  /// The name of the node pool.
  final String? name,

  /// Networking configuration for this NodePool. If specified, it overrides the cluster-level defaults.
  final NodeNetworkConfigResponseContainerV1beta1? networkConfig,

  /// Specifies the node placement policy.
  final PlacementPolicyResponseContainerV1beta1? placementPolicy,

  /// [Output only] The pod CIDR block size per node in this node pool.
  final int? podIpv4CidrSize,

  /// Specifies the configuration of queued provisioning.
  final QueuedProvisioningResponseContainerV1beta1? queuedProvisioning,

  /// [Output only] Server-defined URL for the resource.
  final String? selfLink,

  /// [Output only] The status of the nodes in this pool instance.
  final String? status,

  /// [Output only] Deprecated. Use conditions instead. Additional information about the current status of this node pool instance, if available.
  final String? statusMessage,

  /// [Output only] Update info contains relevant information during a node pool update.
  final UpdateInfoResponseContainerV1beta1? updateInfo,

  /// Upgrade settings control disruption and speed of the upgrade.
  final UpgradeSettingsResponseContainerV1beta1? upgradeSettings,

  /// The version of Kubernetes running on this NodePool's nodes. If unspecified, it defaults as described [here](https://cloud.google.com/kubernetes-engine/versioning#specifying_node_version).
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling': ?autoscaling?.toMap(),
      'bestEffortProvisioning': ?bestEffortProvisioning?.toMap(),
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StatusConditionResponseContainerV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'config': ?config?.toMap(),
      'etag': ?etag,
      'initialNodeCount': ?initialNodeCount,
      'instanceGroupUrls': ?instanceGroupUrls,
      'locations': ?locations,
      'management': ?management?.toMap(),
      'maxPodsConstraint': ?maxPodsConstraint?.toMap(),
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'placementPolicy': ?placementPolicy?.toMap(),
      'podIpv4CidrSize': ?podIpv4CidrSize,
      'queuedProvisioning': ?queuedProvisioning?.toMap(),
      'selfLink': ?selfLink,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'updateInfo': ?updateInfo?.toMap(),
      'upgradeSettings': ?upgradeSettings?.toMap(),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeNullableObject(
        map['autoscaling'],
        NodePoolAutoscalingResponseContainerV1beta1.fromMap,
      ),
      bestEffortProvisioning: pulumi.decodeNullableObject(
        map['bestEffortProvisioning'],
        BestEffortProvisioningResponseContainerV1beta1.fromMap,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusConditionResponseContainerV1beta1.fromMap,
        ),
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        NodeConfigResponseContainerV1beta1.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      initialNodeCount: pulumi.decodeOptional(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeOptional(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      management: pulumi.decodeNullableObject(
        map['management'],
        NodeManagementResponseContainerV1beta1.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeNullableObject(
        map['maxPodsConstraint'],
        MaxPodsConstraintResponseContainerV1beta1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NodeNetworkConfigResponseContainerV1beta1.fromMap,
      ),
      placementPolicy: pulumi.decodeNullableObject(
        map['placementPolicy'],
        PlacementPolicyResponseContainerV1beta1.fromMap,
      ),
      podIpv4CidrSize: pulumi.decodeOptional(
        map['podIpv4CidrSize'],
        pulumi.decodeInt,
      ),
      queuedProvisioning: pulumi.decodeNullableObject(
        map['queuedProvisioning'],
        QueuedProvisioningResponseContainerV1beta1.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      updateInfo: pulumi.decodeNullableObject(
        map['updateInfo'],
        UpdateInfoResponseContainerV1beta1.fromMap,
      ),
      upgradeSettings: pulumi.decodeNullableObject(
        map['upgradeSettings'],
        UpgradeSettingsResponseContainerV1beta1.fromMap,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
