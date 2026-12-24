// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_node_group_launch_template.dart';
import 'get_node_group_remote_access.dart';
import 'get_node_group_resource.dart';
import 'get_node_group_scaling_config.dart';
import 'get_node_group_taint.dart';
import 'get_node_group_update_config.dart';
import 'get_node_group_warm_pool_config.dart';

/// Result data returned by getNodeGroup.
class const GetNodeGroupResult({
  /// Type of AMI associated with the EKS Node Group.
  final String? amiType,

  /// ARN of the EKS Node Group.
  final String? arn,

  /// Type of capacity associated with the EKS Node Group. Valid values: `ON_DEMAND`, `SPOT`.
  final String? capacityType,
  final String? clusterName,

  /// Disk size in GiB for worker nodes.
  final int? diskSize,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of instance types associated with the EKS Node Group.
  final List<String>? instanceTypes,

  /// Key-value map of Kubernetes labels. Only labels that are applied with the EKS API are managed by this argument. Other Kubernetes labels applied to the EKS Node Group will not be managed.
  final Map<String, String>? labels,

  /// Nested attribute containing information about the launch template used to create the EKS Node Group.
  final List<GetNodeGroupLaunchTemplate>? launchTemplates,
  final String? nodeGroupName,

  /// ARN of the IAM Role that provides permissions for the EKS Node Group.
  final String? nodeRoleArn,
  final String? region,

  /// AMI version of the EKS Node Group.
  final String? releaseVersion,

  /// Configuration block with remote access settings.
  final List<GetNodeGroupRemoteAccess>? remoteAccesses,

  /// List of objects containing information about underlying resources.
  final List<GetNodeGroupResource>? resources,

  /// Configuration block with scaling settings.
  final List<GetNodeGroupScalingConfig>? scalingConfigs,

  /// Status of the EKS Node Group.
  final String? status,

  /// Identifiers of EC2 Subnets to associate with the EKS Node Group.
  final List<String>? subnetIds,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,

  /// List of objects containing information about taints applied to the nodes in the EKS Node Group.
  final List<GetNodeGroupTaint>? taints,
  final List<GetNodeGroupUpdateConfig>? updateConfigs,

  /// Kubernetes version.
  final String? version,

  /// Configuration block with EC2 Auto Scaling warm pool settings.
  final List<GetNodeGroupWarmPoolConfig>? warmPoolConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiType': ?amiType,
      'arn': ?arn,
      'capacityType': ?capacityType,
      'clusterName': ?clusterName,
      'diskSize': ?diskSize,
      'id': ?id,
      'instanceTypes': ?instanceTypes,
      'labels': ?labels,
      'launchTemplates': ?switch (launchTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNodeGroupLaunchTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeGroupName': ?nodeGroupName,
      'nodeRoleArn': ?nodeRoleArn,
      'region': ?region,
      'releaseVersion': ?releaseVersion,
      'remoteAccesses': ?switch (remoteAccesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNodeGroupRemoteAccess,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNodeGroupResource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'scalingConfigs': ?switch (scalingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNodeGroupScalingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'taints': ?switch (taints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNodeGroupTaint, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateConfigs': ?switch (updateConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNodeGroupUpdateConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
      'warmPoolConfigs': ?switch (warmPoolConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNodeGroupWarmPoolConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiType: pulumi.decodeOptional(map['amiType'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      capacityType: pulumi.decodeOptional(
        map['capacityType'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      diskSize: pulumi.decodeOptional(map['diskSize'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceTypes: pulumi.decodeOptional(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchTemplates: pulumi.decodeOptional(
        map['launchTemplates'],
        (value) =>
            pulumi.decodeObjectList(value, GetNodeGroupLaunchTemplate.fromMap),
      ),
      nodeGroupName: pulumi.decodeOptional(
        map['nodeGroupName'],
        pulumi.decodeString,
      ),
      nodeRoleArn: pulumi.decodeOptional(
        map['nodeRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      releaseVersion: pulumi.decodeOptional(
        map['releaseVersion'],
        pulumi.decodeString,
      ),
      remoteAccesses: pulumi.decodeOptional(
        map['remoteAccesses'],
        (value) =>
            pulumi.decodeObjectList(value, GetNodeGroupRemoteAccess.fromMap),
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, GetNodeGroupResource.fromMap),
      ),
      scalingConfigs: pulumi.decodeOptional(
        map['scalingConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetNodeGroupScalingConfig.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptional(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, GetNodeGroupTaint.fromMap),
      ),
      updateConfigs: pulumi.decodeOptional(
        map['updateConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetNodeGroupUpdateConfig.fromMap),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      warmPoolConfigs: pulumi.decodeOptional(
        map['warmPoolConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetNodeGroupWarmPoolConfig.fromMap),
      ),
    );
  }
}
