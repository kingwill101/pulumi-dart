// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_specification.dart';
import 'remote_access.dart';
import 'scaling_config.dart';
import 'taint.dart';
import 'update_config.dart';

/// Definition of awsEksNodegroup
class const AwsEksNodegroupProperties({
  /// The AMI type for your node group.
  final pulumi.Input<String?>? amiType,

  /// Property arn
  final pulumi.Input<String?>? arn,

  /// The capacity type of your managed node group.
  final pulumi.Input<String?>? capacityType,

  /// Name of the cluster to create the node group in.
  final pulumi.Input<String?>? clusterName,

  /// The root device disk size (in GiB) for your node group instances.
  final pulumi.Input<int?>? diskSize,

  /// Force the update if the existing node group's pods are unable to be drained due to a pod disruption budget issue.
  final pulumi.Input<bool?>? forceUpdateEnabled,

  /// Property id
  final pulumi.Input<String?>? id,

  /// Specify the instance types for a node group.
  final pulumi.Input<List<String>?>? instanceTypes,

  /// The Kubernetes labels to be applied to the nodes in the node group when they are created.
  final pulumi.Input<Map<String, String>?>? labels,

  /// An object representing a node group's launch template specification. An object representing a launch template specification for AWS EKS Nodegroup.
  final pulumi.Input<LaunchTemplateSpecification?>? launchTemplate,

  /// The Amazon Resource Name (ARN) of the IAM role to associate with your node group.
  final pulumi.Input<String?>? nodeRole,

  /// The unique name to give your node group.
  final pulumi.Input<String?>? nodegroupName,

  /// The AMI version of the Amazon EKS-optimized AMI to use with your node group.
  final pulumi.Input<String?>? releaseVersion,

  /// The remote access (SSH) configuration to use with your node group. An object representing a remote access configuration specification for AWS EKS Nodegroup.
  final pulumi.Input<RemoteAccess?>? remoteAccess,

  /// The scaling configuration details for the Auto Scaling group that is created for your node group. An object representing a auto scaling group specification for AWS EKS Nodegroup.
  final pulumi.Input<ScalingConfig?>? scalingConfig,

  /// The subnets to use for the Auto Scaling group that is created for your node group.
  final pulumi.Input<List<String>?>? subnets,

  /// The metadata, as key-value pairs, to apply to the node group to assist with categorization and organization. Follows same schema as Labels for consistency.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Kubernetes taints to be applied to the nodes in the node group when they are created.
  final pulumi.Input<List<Taint>?>? taints,

  /// The node group update configuration. The node group update configuration.
  final pulumi.Input<UpdateConfig?>? updateConfig,

  /// The Kubernetes version to use for your managed nodes.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiType': ?amiType,
      'arn': ?arn,
      'capacityType': ?capacityType,
      'clusterName': ?clusterName,
      'diskSize': ?diskSize,
      'forceUpdateEnabled': ?forceUpdateEnabled,
      'id': ?id,
      'instanceTypes': ?instanceTypes,
      'labels': ?labels,
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateSpecification,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'nodeRole': ?nodeRole,
      'nodegroupName': ?nodegroupName,
      'releaseVersion': ?releaseVersion,
      'remoteAccess':
          ?pulumi.Input.mapOptionalInputValue<
            RemoteAccess,
            Map<String, dynamic>
          >(remoteAccess, (value) => value.toMap()),
      'scalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingConfig,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'subnets': ?subnets,
      'tags': ?tags,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Taint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) => pulumi.Input.encodeList<Taint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'updateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            UpdateConfig,
            Map<String, dynamic>
          >(updateConfig, (value) => value.toMap()),
      'version': ?version,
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
      forceUpdateEnabled: pulumi.decodeOptionalInput(
        map['forceUpdateEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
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
        LaunchTemplateSpecification.fromMap,
      ),
      nodeRole: pulumi.decodeOptionalInput(
        map['nodeRole'],
        pulumi.decodeString,
      ),
      nodegroupName: pulumi.decodeOptionalInput(
        map['nodegroupName'],
        pulumi.decodeString,
      ),
      releaseVersion: pulumi.decodeOptionalInput(
        map['releaseVersion'],
        pulumi.decodeString,
      ),
      remoteAccess: pulumi.decodeOptionalObjectInput(
        map['remoteAccess'],
        RemoteAccess.fromMap,
      ),
      scalingConfig: pulumi.decodeOptionalObjectInput(
        map['scalingConfig'],
        ScalingConfig.fromMap,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, Taint.fromMap),
      ),
      updateConfig: pulumi.decodeOptionalObjectInput(
        map['updateConfig'],
        UpdateConfig.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
