import 'package:pulumi/pulumi.dart' as pulumi;

import 'nodeadm_options.dart';
import 'operating_system.dart';
import 'taint.dart';

import 'package:pulumi_aws/ec2.dart' as pulumi_aws_ec2;
import 'package:pulumi_aws/iam.dart' as pulumi_aws_iam;

/// {@template pulumi_index_node_group_v2_args_doc}
/// The set of arguments for NodeGroupV2.
/// {@endtemplate}
/// {@macro pulumi_index_node_group_v2_args_doc}
class const NodeGroupV2Args({
  /// The AMI ID to use for the worker nodes.
  ///
  /// Defaults to the latest recommended EKS Optimized Linux AMI from the AWS Systems Manager Parameter Store.
  ///
  /// Note: `amiId` and `gpu` are mutually exclusive.
  ///
  /// See for more details:
  /// - https://docs.aws.amazon.com/eks/latest/userguide/eks-optimized-ami.html.
  final pulumi.Input<String?>? amiId,

  /// The AMI Type to use for the worker nodes.
  ///
  /// Only applicable when setting an AMI ID that is of type `arm64`.
  ///
  /// Note: `amiType` and `gpu` are mutually exclusive.
  final pulumi.Input<String?>? amiType,

  /// The tags to apply to the NodeGroup's AutoScalingGroup in the CloudFormation Stack.
  ///
  /// Per AWS, all stack-level tags, including automatically created tags, and the `cloudFormationTags` option are propagated to resources that AWS CloudFormation supports, including the AutoScalingGroup. See https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-resource-tags.html
  ///
  /// Note: Given the inheritance of auto-generated CF tags and `cloudFormationTags`, you should either supply the tag in `autoScalingGroupTags` or `cloudFormationTags`, but not both.
  final pulumi.Input<Map<String, String>?>? autoScalingGroupTags,

  /// Additional args to pass directly to `/etc/eks/bootstrap.sh`. For details on available options, see: https://github.com/awslabs/amazon-eks-ami/blob/master/files/bootstrap.sh. Note that the `--apiserver-endpoint`, `--b64-cluster-ca` and `--kubelet-extra-args` flags are included automatically based on other configuration parameters.
  final pulumi.Input<String?>? bootstrapExtraArgs,

  /// The configuration settings for Bottlerocket OS.
  /// The settings will get merged with the base settings the provider uses to configure Bottlerocket.
  ///
  /// This includes:
  /// - settings.kubernetes.api-server
  /// - settings.kubernetes.cluster-certificate
  /// - settings.kubernetes.cluster-name
  /// - settings.kubernetes.cluster-dns-ip
  ///
  /// For an overview of the available settings, see https://bottlerocket.dev/en/os/1.20.x/api/settings/.
  final pulumi.Input<Map<String, dynamic>?>? bottlerocketSettings,

  /// The tags to apply to the CloudFormation Stack of the Worker NodeGroup.
  ///
  /// Note: Given the inheritance of auto-generated CF tags and `cloudFormationTags`, you should either supply the tag in `autoScalingGroupTags` or `cloudFormationTags`, but not both.
  final pulumi.Input<Map<String, String>?>? cloudFormationTags,

  /// The target EKS cluster.
  required final pulumi.Input<dynamic> cluster,

  /// The ingress rule that gives node group access.
  final pulumi.Input<pulumi_aws_ec2.SecurityGroupRule?>? clusterIngressRule,

  /// The ID of the ingress rule that gives node group access.
  final pulumi.Input<String?>? clusterIngressRuleId,

  /// The number of worker nodes that should be running in the cluster. Defaults to 2.
  final pulumi.Input<int?>? desiredCapacity,

  /// Enables/disables detailed monitoring of the EC2 instances.
  ///
  /// With detailed monitoring, all metrics, including status check metrics, are available in 1-minute intervals.
  /// When enabled, you can also get aggregated data across groups of similar instances.
  ///
  /// Note: You are charged per metric that is sent to CloudWatch. You are not charged for data storage.
  /// For more information, see "Paid tier" and "Example 1 - EC2 Detailed Monitoring" here https://aws.amazon.com/cloudwatch/pricing/.
  final pulumi.Input<bool?>? enableDetailedMonitoring,

  /// Encrypt the root block device of the nodes in the node group.
  final pulumi.Input<bool?>? encryptRootBlockDevice,

  /// Extra security groups to attach on all nodes in this worker node group.
  ///
  /// This additional set of security groups captures any user application rules that will be needed for the nodes.
  final pulumi.Input<List<pulumi_aws_ec2.SecurityGroup>?>?
  extraNodeSecurityGroups,

  /// Use the latest recommended EKS Optimized Linux AMI with GPU support for the worker nodes from the AWS Systems Manager Parameter Store.
  ///
  /// Defaults to false.
  ///
  /// Note: `gpu` and `amiId` are mutually exclusive.
  ///
  /// See for more details:
  /// - https://docs.aws.amazon.com/eks/latest/userguide/eks-optimized-ami.html
  /// - https://docs.aws.amazon.com/eks/latest/userguide/retrieve-ami-id.html
  final pulumi.Input<bool?>? gpu,

  /// Whether to ignore changes to the desired size of the Auto Scaling Group. This is useful when using Cluster Autoscaler.
  ///
  /// See [EKS best practices](https://aws.github.io/aws-eks-best-practices/cluster-autoscaling/) for more details.
  final pulumi.Input<bool?>? ignoreScalingChanges,

  /// The IAM InstanceProfile to use on the NodeGroup. Properties instanceProfile and instanceProfileName are mutually exclusive.
  final pulumi.Input<pulumi_aws_iam.InstanceProfile?>? instanceProfile,

  /// The name of the IAM InstanceProfile to use on the NodeGroup. Properties instanceProfile and instanceProfileName are mutually exclusive.
  final pulumi.Input<String?>? instanceProfileName,

  /// The instance type to use for the cluster's nodes. Defaults to "t3.medium".
  final pulumi.Input<String?>? instanceType,

  /// Name of the key pair to use for SSH access to worker nodes.
  final pulumi.Input<String?>? keyName,

  /// Extra args to pass to the Kubelet. Corresponds to the options passed in the `--kubeletExtraArgs` flag to `/etc/eks/bootstrap.sh`. For example, '--port=10251 --address=0.0.0.0'. Note that the `labels` and `taints` properties will be applied to this list (using `--node-labels` and `--register-with-taints` respectively) after to the explicit `kubeletExtraArgs`.
  final pulumi.Input<String?>? kubeletExtraArgs,

  /// Custom k8s node labels to be attached to each worker node. Adds the given key/value pairs to the `--node-labels` kubelet argument.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The tag specifications to apply to the launch template.
  final pulumi.Input<List<pulumi_aws_ec2.LaunchTemplateTagSpecification>?>?
  launchTemplateTagSpecifications,

  /// The maximum number of worker nodes running in the cluster. Defaults to 2.
  final pulumi.Input<int?>? maxSize,

  /// The minimum amount of instances that should remain available during an instance refresh, expressed as a percentage. Defaults to 50.
  final pulumi.Input<int?>? minRefreshPercentage,

  /// The minimum number of worker nodes running in the cluster. Defaults to 1.
  final pulumi.Input<int?>? minSize,

  /// Whether or not to auto-assign public IP addresses on the EKS worker nodes. If this toggle is set to true, the EKS workers will be auto-assigned public IPs. If false, they will not be auto-assigned public IPs.
  final pulumi.Input<bool?>? nodeAssociatePublicIpAddress,

  /// Public key material for SSH access to worker nodes. See allowed formats at:
  /// https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html
  /// If not provided, no SSH access is enabled on VMs.
  final pulumi.Input<String?>? nodePublicKey,

  /// Whether the root block device should be deleted on termination of the instance. Defaults to true.
  final pulumi.Input<bool?>? nodeRootVolumeDeleteOnTermination,

  /// Whether to encrypt a cluster node's root volume. Defaults to false.
  final pulumi.Input<bool?>? nodeRootVolumeEncrypted,

  /// The amount of provisioned IOPS. This is only valid with a volumeType of 'io1'.
  final pulumi.Input<int?>? nodeRootVolumeIops,

  /// The size in GiB of a cluster node's root volume. Defaults to 20.
  final pulumi.Input<int?>? nodeRootVolumeSize,

  /// Provisioned throughput performance in integer MiB/s for a cluster node's root volume. This is only valid with a volumeType of 'gp3'.
  final pulumi.Input<int?>? nodeRootVolumeThroughput,

  /// Configured EBS type for a cluster node's root volume. Default is 'gp2'. Supported values are 'standard', 'gp2', 'gp3', 'st1', 'sc1', 'io1'.
  final pulumi.Input<String?>? nodeRootVolumeType,

  /// The security group for the worker node group to communicate with the cluster.
  ///
  /// This security group requires specific inbound and outbound rules.
  ///
  /// See for more details:
  /// https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html
  ///
  /// Note: The `nodeSecurityGroup` option and the cluster option`nodeSecurityGroupTags` are mutually exclusive.
  final pulumi.Input<pulumi_aws_ec2.SecurityGroup?>? nodeSecurityGroup,

  /// The ID of the security group for the worker node group to communicate with the cluster.
  ///
  /// This security group requires specific inbound and outbound rules.
  ///
  /// See for more details:
  /// https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html
  ///
  /// Note: The `nodeSecurityGroupId` option and the cluster option `nodeSecurityGroupTags` are mutually exclusive.
  final pulumi.Input<String?>? nodeSecurityGroupId,

  /// The set of subnets to override and use for the worker node group.
  ///
  /// Setting this option overrides which subnets to use for the worker node group, regardless if the cluster's `subnetIds` is set, or if `publicSubnetIds` and/or `privateSubnetIds` were set.
  final pulumi.Input<List<String>?>? nodeSubnetIds,

  /// Extra code to run on node startup. This code will run after the AWS EKS bootstrapping code and before the node signals its readiness to the managing CloudFormation stack. This code must be a typical user data script: critically it must begin with an interpreter directive (i.e. a `#!`).
  final pulumi.Input<String?>? nodeUserData,

  /// User specified code to run on node startup. This code is expected to handle the full AWS EKS bootstrapping code and signal node readiness to the managing CloudFormation stack. This code must be a complete and executable user data script in bash (Linux) or powershell (Windows).
  ///
  /// See for more details: https://docs.aws.amazon.com/eks/latest/userguide/worker.html
  final pulumi.Input<String?>? nodeUserDataOverride,

  /// Extra nodeadm configuration sections to be added to the nodeadm user data. This can be shell scripts, nodeadm NodeConfig or any other user data compatible script. When configuring additional nodeadm NodeConfig sections, they'll be merged with the base settings the provider sets. You can overwrite base settings or provide additional settings this way.
  /// The base settings the provider sets are:
  /// - cluster.name
  /// - cluster.apiServerEndpoint
  /// - cluster.certificateAuthority
  /// - cluster.cidr
  ///
  /// Note: This is only applicable when using AL2023.
  /// See for more details:
  /// - https://awslabs.github.io/amazon-eks-ami/nodeadm/
  /// - https://awslabs.github.io/amazon-eks-ami/nodeadm/doc/api/
  final pulumi.Input<List<NodeadmOptions>?>? nodeadmExtraOptions,

  /// The type of OS to use for the node group. Will be used to determine the right EKS optimized AMI to use based on the instance types and gpu configuration.
  /// Valid values are `RECOMMENDED`, `AL2`, `AL2023` and `Bottlerocket`.
  ///
  /// Defaults to the current recommended OS.
  final pulumi.Input<OperatingSystem?>? operatingSystem,

  /// Bidding price for spot instance. If set, only spot instances will be added as worker node.
  final pulumi.Input<String?>? spotPrice,

  /// Custom k8s node taints to be attached to each worker node. Adds the given taints to the `--register-with-taints` kubelet argument
  final pulumi.Input<Map<String, Taint>?>? taints,

  /// Desired Kubernetes master / control plane version. If you do not specify a value, the latest available version is used.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiId': ?amiId,
      'amiType': ?amiType,
      'autoScalingGroupTags': ?autoScalingGroupTags,
      'bootstrapExtraArgs': ?bootstrapExtraArgs,
      'bottlerocketSettings': ?bottlerocketSettings,
      'cloudFormationTags': ?cloudFormationTags,
      'cluster': cluster,
      'clusterIngressRule': ?clusterIngressRule,
      'clusterIngressRuleId': ?clusterIngressRuleId,
      'desiredCapacity': ?desiredCapacity,
      'enableDetailedMonitoring': ?enableDetailedMonitoring,
      'encryptRootBlockDevice': ?encryptRootBlockDevice,
      'extraNodeSecurityGroups': ?extraNodeSecurityGroups,
      'gpu': ?gpu,
      'ignoreScalingChanges': ?ignoreScalingChanges,
      'instanceProfile': ?instanceProfile,
      'instanceProfileName': ?instanceProfileName,
      'instanceType': ?instanceType,
      'keyName': ?keyName,
      'kubeletExtraArgs': ?kubeletExtraArgs,
      'labels': ?labels,
      'launchTemplateTagSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_ec2.LaunchTemplateTagSpecification>,
            List<Map<String, dynamic>>
          >(
            launchTemplateTagSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_ec2.LaunchTemplateTagSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxSize': ?maxSize,
      'minRefreshPercentage': ?minRefreshPercentage,
      'minSize': ?minSize,
      'nodeAssociatePublicIpAddress': ?nodeAssociatePublicIpAddress,
      'nodePublicKey': ?nodePublicKey,
      'nodeRootVolumeDeleteOnTermination': ?nodeRootVolumeDeleteOnTermination,
      'nodeRootVolumeEncrypted': ?nodeRootVolumeEncrypted,
      'nodeRootVolumeIops': ?nodeRootVolumeIops,
      'nodeRootVolumeSize': ?nodeRootVolumeSize,
      'nodeRootVolumeThroughput': ?nodeRootVolumeThroughput,
      'nodeRootVolumeType': ?nodeRootVolumeType,
      'nodeSecurityGroup': ?nodeSecurityGroup,
      'nodeSecurityGroupId': ?nodeSecurityGroupId,
      'nodeSubnetIds': ?nodeSubnetIds,
      'nodeUserData': ?nodeUserData,
      'nodeUserDataOverride': ?nodeUserDataOverride,
      'nodeadmExtraOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeadmOptions>,
            List<Map<String, dynamic>>
          >(
            nodeadmExtraOptions,
            (value) =>
                pulumi.Input.encodeList<NodeadmOptions, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'operatingSystem':
          ?pulumi.Input.mapOptionalInputValue<OperatingSystem, String>(
            operatingSystem,
            (value) => value.wireValue,
          ),
      'spotPrice': ?spotPrice,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Taint>,
            Map<String, Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeMapValues<Taint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiId: pulumi.decodeOptionalInput(map['amiId'], pulumi.decodeString),
      amiType: pulumi.decodeOptionalInput(map['amiType'], pulumi.decodeString),
      autoScalingGroupTags: pulumi.decodeOptionalInput(
        map['autoScalingGroupTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bootstrapExtraArgs: pulumi.decodeOptionalInput(
        map['bootstrapExtraArgs'],
        pulumi.decodeString,
      ),
      bottlerocketSettings: pulumi.decodeOptionalInput(
        map['bottlerocketSettings'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      cloudFormationTags: pulumi.decodeOptionalInput(
        map['cloudFormationTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cluster: pulumi.decodeInput(map['cluster'], (value) => value),
      clusterIngressRule: pulumi.decodeOptionalInput(
        map['clusterIngressRule'],
        (value) => value as pulumi_aws_ec2.SecurityGroupRule,
      ),
      clusterIngressRuleId: pulumi.decodeOptionalInput(
        map['clusterIngressRuleId'],
        pulumi.decodeString,
      ),
      desiredCapacity: pulumi.decodeOptionalInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      enableDetailedMonitoring: pulumi.decodeOptionalInput(
        map['enableDetailedMonitoring'],
        pulumi.decodeBool,
      ),
      encryptRootBlockDevice: pulumi.decodeOptionalInput(
        map['encryptRootBlockDevice'],
        pulumi.decodeBool,
      ),
      extraNodeSecurityGroups: pulumi.decodeOptionalInput(
        map['extraNodeSecurityGroups'],
        (value) => pulumi.decodeList(
          value,
          (value) => value as pulumi_aws_ec2.SecurityGroup,
        ),
      ),
      gpu: pulumi.decodeOptionalInput(map['gpu'], pulumi.decodeBool),
      ignoreScalingChanges: pulumi.decodeOptionalInput(
        map['ignoreScalingChanges'],
        pulumi.decodeBool,
      ),
      instanceProfile: pulumi.decodeOptionalInput(
        map['instanceProfile'],
        (value) => value as pulumi_aws_iam.InstanceProfile,
      ),
      instanceProfileName: pulumi.decodeOptionalInput(
        map['instanceProfileName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      kubeletExtraArgs: pulumi.decodeOptionalInput(
        map['kubeletExtraArgs'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchTemplateTagSpecifications: pulumi.decodeOptionalInput(
        map['launchTemplateTagSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_ec2.LaunchTemplateTagSpecification.fromMap,
        ),
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minRefreshPercentage: pulumi.decodeOptionalInput(
        map['minRefreshPercentage'],
        pulumi.decodeInt,
      ),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      nodeAssociatePublicIpAddress: pulumi.decodeOptionalInput(
        map['nodeAssociatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      nodePublicKey: pulumi.decodeOptionalInput(
        map['nodePublicKey'],
        pulumi.decodeString,
      ),
      nodeRootVolumeDeleteOnTermination: pulumi.decodeOptionalInput(
        map['nodeRootVolumeDeleteOnTermination'],
        pulumi.decodeBool,
      ),
      nodeRootVolumeEncrypted: pulumi.decodeOptionalInput(
        map['nodeRootVolumeEncrypted'],
        pulumi.decodeBool,
      ),
      nodeRootVolumeIops: pulumi.decodeOptionalInput(
        map['nodeRootVolumeIops'],
        pulumi.decodeInt,
      ),
      nodeRootVolumeSize: pulumi.decodeOptionalInput(
        map['nodeRootVolumeSize'],
        pulumi.decodeInt,
      ),
      nodeRootVolumeThroughput: pulumi.decodeOptionalInput(
        map['nodeRootVolumeThroughput'],
        pulumi.decodeInt,
      ),
      nodeRootVolumeType: pulumi.decodeOptionalInput(
        map['nodeRootVolumeType'],
        pulumi.decodeString,
      ),
      nodeSecurityGroup: pulumi.decodeOptionalInput(
        map['nodeSecurityGroup'],
        (value) => value as pulumi_aws_ec2.SecurityGroup,
      ),
      nodeSecurityGroupId: pulumi.decodeOptionalInput(
        map['nodeSecurityGroupId'],
        pulumi.decodeString,
      ),
      nodeSubnetIds: pulumi.decodeOptionalInput(
        map['nodeSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeUserData: pulumi.decodeOptionalInput(
        map['nodeUserData'],
        pulumi.decodeString,
      ),
      nodeUserDataOverride: pulumi.decodeOptionalInput(
        map['nodeUserDataOverride'],
        pulumi.decodeString,
      ),
      nodeadmExtraOptions: pulumi.decodeOptionalInput(
        map['nodeadmExtraOptions'],
        (value) => pulumi.decodeObjectList(value, NodeadmOptions.fromMap),
      ),
      operatingSystem: pulumi.decodeEnumOptionalInput(
        map['operatingSystem'],
        OperatingSystem.fromValue,
      ),
      spotPrice: pulumi.decodeOptionalInput(
        map['spotPrice'],
        pulumi.decodeString,
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectMap(value, Taint.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
