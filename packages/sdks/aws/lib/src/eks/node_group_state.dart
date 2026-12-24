// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_launch_template.dart';
import 'node_group_node_repair_config.dart';
import 'node_group_remote_access.dart';
import 'node_group_resource.dart';
import 'node_group_scaling_config.dart';
import 'node_group_taint.dart';
import 'node_group_update_config.dart';
import 'node_group_warm_pool_config.dart';

/// Input properties used for looking up and filtering NodeGroup resources.
class const NodeGroupState({
  /// Type of AMI associated with the EKS Node Group. See the [AWS documentation](https://docs.aws.amazon.com/eks/latest/APIReference/API_Nodegroup.html#AmazonEKS-Type-Nodegroup-amiType) for valid values. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? amiType,

  /// ARN of the EKS Node Group.
  final pulumi.Input<String?>? arn,

  /// Type of capacity associated with the EKS Node Group. Valid values: `ON_DEMAND`, `SPOT`. This provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? capacityType,

  /// Name of the EKS Cluster.
  final pulumi.Input<String?>? clusterName,

  /// Disk size in GiB for worker nodes. Defaults to `50` for Windows, `20` all other node groups. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<int?>? diskSize,

  /// Force version update if existing pods are unable to be drained due to a pod disruption budget issue.
  final pulumi.Input<bool?>? forceUpdateVersion,

  /// List of instance types associated with the EKS Node Group. Defaults to `["t3.medium"]`. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<List<String>?>? instanceTypes,

  /// Key-value map of Kubernetes labels. Only labels that are applied with the EKS API are managed by this argument. Other Kubernetes labels applied to the EKS Node Group will not be managed.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configuration block with Launch Template settings. See `launchTemplate` below for details. Conflicts with `remoteAccess`.
  final pulumi.Input<NodeGroupLaunchTemplate?>? launchTemplate,

  /// Name of the EKS Node Group. If omitted, the provider will assign a random, unique name. Conflicts with `nodeGroupNamePrefix`. The node group name can't be longer than 63 characters. It must start with a letter or digit, but can also include hyphens and underscores for the remaining characters.
  final pulumi.Input<String?>? nodeGroupName,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `nodeGroupName`.
  final pulumi.Input<String?>? nodeGroupNamePrefix,

  /// The node auto repair configuration for the node group. See `nodeRepairConfig` below for details.
  final pulumi.Input<NodeGroupNodeRepairConfig?>? nodeRepairConfig,

  /// ARN of the IAM Role that provides permissions for the EKS Node Group.
  final pulumi.Input<String?>? nodeRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AMI version of the EKS Node Group. Defaults to latest version for Kubernetes version.
  final pulumi.Input<String?>? releaseVersion,

  /// Configuration block with remote access settings. See `remoteAccess` below for details. Conflicts with `launchTemplate`.
  final pulumi.Input<NodeGroupRemoteAccess?>? remoteAccess,

  /// List of objects containing information about underlying resources.
  final pulumi.Input<List<NodeGroupResource>?>? resources,

  /// Configuration block with scaling settings. See `scalingConfig` below for details.
  final pulumi.Input<NodeGroupScalingConfig?>? scalingConfig,

  /// Status of the EKS Node Group.
  final pulumi.Input<String?>? status,

  /// Identifiers of EC2 Subnets to associate with the EKS Node Group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The Kubernetes taints to be applied to the nodes in the node group. Maximum of 50 taints per node group. See taint below for details.
  final pulumi.Input<List<NodeGroupTaint>?>? taints,

  /// Configuration block with update settings. See `updateConfig` below for details.
  final pulumi.Input<NodeGroupUpdateConfig?>? updateConfig,

  /// Kubernetes version. Defaults to EKS Cluster Kubernetes version. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? version,

  /// Configuration block with EC2 Auto Scaling warm pool settings. Including this block enables the warm pool; removing it disables and removes the warm pool. See `warmPoolConfig` below for details.
  final pulumi.Input<NodeGroupWarmPoolConfig?>? warmPoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiType': ?amiType,
      'arn': ?arn,
      'capacityType': ?capacityType,
      'clusterName': ?clusterName,
      'diskSize': ?diskSize,
      'forceUpdateVersion': ?forceUpdateVersion,
      'instanceTypes': ?instanceTypes,
      'labels': ?labels,
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'nodeGroupName': ?nodeGroupName,
      'nodeGroupNamePrefix': ?nodeGroupNamePrefix,
      'nodeRepairConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupNodeRepairConfig,
            Map<String, dynamic>
          >(nodeRepairConfig, (value) => value.toMap()),
      'nodeRoleArn': ?nodeRoleArn,
      'region': ?region,
      'releaseVersion': ?releaseVersion,
      'remoteAccess':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupRemoteAccess,
            Map<String, dynamic>
          >(remoteAccess, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeGroupResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  NodeGroupResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupScalingConfig,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'status': ?status,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeGroupTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<NodeGroupTaint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'updateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupUpdateConfig,
            Map<String, dynamic>
          >(updateConfig, (value) => value.toMap()),
      'version': ?version,
      'warmPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupWarmPoolConfig,
            Map<String, dynamic>
          >(warmPoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiType: pulumi.decodeOptionalInput(map['amiType'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityType: pulumi.decodeOptionalInput(
        map['capacityType'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      diskSize: pulumi.decodeOptionalInput(map['diskSize'], pulumi.decodeInt),
      forceUpdateVersion: pulumi.decodeOptionalInput(
        map['forceUpdateVersion'],
        pulumi.decodeBool,
      ),
      instanceTypes: pulumi.decodeOptionalInput(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchTemplate: pulumi.decodeOptionalObjectInput(
        map['launchTemplate'],
        NodeGroupLaunchTemplate.fromMap,
      ),
      nodeGroupName: pulumi.decodeOptionalInput(
        map['nodeGroupName'],
        pulumi.decodeString,
      ),
      nodeGroupNamePrefix: pulumi.decodeOptionalInput(
        map['nodeGroupNamePrefix'],
        pulumi.decodeString,
      ),
      nodeRepairConfig: pulumi.decodeOptionalObjectInput(
        map['nodeRepairConfig'],
        NodeGroupNodeRepairConfig.fromMap,
      ),
      nodeRoleArn: pulumi.decodeOptionalInput(
        map['nodeRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseVersion: pulumi.decodeOptionalInput(
        map['releaseVersion'],
        pulumi.decodeString,
      ),
      remoteAccess: pulumi.decodeOptionalObjectInput(
        map['remoteAccess'],
        NodeGroupRemoteAccess.fromMap,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, NodeGroupResource.fromMap),
      ),
      scalingConfig: pulumi.decodeOptionalObjectInput(
        map['scalingConfig'],
        NodeGroupScalingConfig.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, NodeGroupTaint.fromMap),
      ),
      updateConfig: pulumi.decodeOptionalObjectInput(
        map['updateConfig'],
        NodeGroupUpdateConfig.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      warmPoolConfig: pulumi.decodeOptionalObjectInput(
        map['warmPoolConfig'],
        NodeGroupWarmPoolConfig.fromMap,
      ),
    );
  }
}
