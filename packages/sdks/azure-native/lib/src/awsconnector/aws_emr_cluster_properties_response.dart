// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_response.dart';
import 'configuration_response.dart';
import 'ec2_instance_attributes_response.dart';
import 'emr_cluster_status_response.dart';
import 'instance_collection_type_enum_value_response.dart';
import 'kerberos_attributes_response.dart';
import 'placement_group_config_response.dart';
import 'repo_upgrade_on_boot_enum_value_response.dart';
import 'scale_down_behavior_enum_value_response.dart';
import 'tag_response.dart';

/// Definition of awsEmrCluster
class const AwsEmrClusterPropertiesResponse({
  /// &lt;p&gt;The applications installed on this cluster.&lt;/p&gt;
  final pulumi.Input<List<ApplicationResponse>?>? applications,

  /// &lt;p&gt;An IAM role for automatic scaling policies. The default role is &lt;code&gt;EMR_AutoScaling_DefaultRole&lt;/code&gt;. The IAM role provides permissions that the automatic scaling feature requires to launch and terminate Amazon EC2 instances in an instance group.&lt;/p&gt;
  final pulumi.Input<String?>? autoScalingRole,

  /// &lt;p&gt;Specifies whether the cluster should terminate after completing all steps.&lt;/p&gt;
  final pulumi.Input<bool?>? autoTerminate,

  /// &lt;p&gt;The Amazon Resource Name of the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? clusterArn,

  /// &lt;p&gt;Applies only to Amazon EMR releases 4.x and later. The list of configurations that are supplied to the Amazon EMR cluster.&lt;/p&gt;
  final pulumi.Input<List<ConfigurationResponse>?>? configurations,

  /// &lt;p&gt;Available only in Amazon EMR releases 5.7.0 and later. The ID of a custom Amazon EBS-backed Linux AMI if the cluster uses a custom AMI.&lt;/p&gt;
  final pulumi.Input<String?>? customAmiId,

  /// &lt;p&gt;The IOPS, of the Amazon EBS root device volume of the Linux AMI that is used for each Amazon EC2 instance. Available in Amazon EMR releases 6.15.0 and later.&lt;/p&gt;
  final pulumi.Input<int?>? ebsRootVolumeIops,

  /// &lt;p&gt;The size, in GiB, of the Amazon EBS root device volume of the Linux AMI that is used for each Amazon EC2 instance. Available in Amazon EMR releases 4.x and later.&lt;/p&gt;
  final pulumi.Input<int?>? ebsRootVolumeSize,

  /// &lt;p&gt;The throughput, in MiB/s, of the Amazon EBS root device volume of the Linux AMI that is used for each Amazon EC2 instance. Available in Amazon EMR releases 6.15.0 and later.&lt;/p&gt;
  final pulumi.Input<int?>? ebsRootVolumeThroughput,

  /// &lt;p&gt;Provides information about the Amazon EC2 instances in a cluster grouped by category. For example, key name, subnet ID, IAM instance profile, and so on.&lt;/p&gt;
  final pulumi.Input<Ec2InstanceAttributesResponse?>? ec2InstanceAttributes,

  /// &lt;p&gt;The unique identifier for the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? id,

  /// &lt;note&gt; &lt;p&gt;The instance fleet configuration is available only in Amazon EMR releases 4.8.0 and later, excluding 5.0.x versions.&lt;/p&gt; &lt;/note&gt; &lt;p&gt;The instance group configuration of the cluster. A value of &lt;code&gt;INSTANCE_GROUP&lt;/code&gt; indicates a uniform instance group configuration. A value of &lt;code&gt;INSTANCE_FLEET&lt;/code&gt; indicates an instance fleets configuration.&lt;/p&gt;
  final pulumi.Input<InstanceCollectionTypeEnumValueResponse?>?
  instanceCollectionType,

  /// &lt;p&gt;Attributes for Kerberos configuration when Kerberos authentication is enabled using a security configuration. For more information see &lt;a href='https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-kerberos.html'&gt;Use Kerberos Authentication&lt;/a&gt; in the &lt;i&gt;Amazon EMR Management Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<KerberosAttributesResponse?>? kerberosAttributes,

  /// &lt;p&gt; The KMS key used for encrypting log files. This attribute is only available with Amazon EMR 5.30.0 and later, excluding Amazon EMR 6.0.0. &lt;/p&gt;
  final pulumi.Input<String?>? logEncryptionKmsKeyId,

  /// &lt;p&gt;The path to the Amazon S3 location where logs for this cluster are stored.&lt;/p&gt;
  final pulumi.Input<String?>? logUri,

  /// &lt;p&gt;The DNS name of the master node. If the cluster is on a private subnet, this is the private DNS name. On a public subnet, this is the public DNS name.&lt;/p&gt;
  final pulumi.Input<String?>? masterPublicDnsName,

  /// &lt;p&gt;The name of the cluster. This parameter can't contain the characters &lt;, &gt;, $, |, or ` (backtick).&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;An approximation of the cost of the cluster, represented in m1.small/hours. This value is incremented one time for every hour an m1.small instance runs. Larger instances are weighted more, so an Amazon EC2 instance that is roughly four times more expensive would result in the normalized instance hours being incremented by four. This result is only an approximation and does not reflect the actual billing rate.&lt;/p&gt;
  final pulumi.Input<int?>? normalizedInstanceHours,

  /// &lt;p&gt;The Amazon Linux release specified in a cluster launch RunJobFlow request. If no Amazon Linux release was specified, the default Amazon Linux release is shown in the response.&lt;/p&gt;
  final pulumi.Input<String?>? osReleaseLabel,

  /// &lt;p&gt; The Amazon Resource Name (ARN) of the Outpost where the cluster is launched. &lt;/p&gt;
  final pulumi.Input<String?>? outpostArn,

  /// &lt;p&gt;Placement group configured for an Amazon EMR cluster.&lt;/p&gt;
  final pulumi.Input<List<PlacementGroupConfigResponse>?>? placementGroups,

  /// &lt;p&gt;The Amazon EMR release label, which determines the version of open-source application packages installed on the cluster. Release labels are in the form &lt;code&gt;emr-x.x.x&lt;/code&gt;, where x.x.x is an Amazon EMR release version such as &lt;code&gt;emr-5.14.0&lt;/code&gt;. For more information about Amazon EMR release versions and included application versions and features, see &lt;a href='https://docs.aws.amazon.com/emr/latest/ReleaseGuide/'&gt;https://docs.aws.amazon.com/emr/latest/ReleaseGuide/&lt;/a&gt;. The release label applies only to Amazon EMR releases version 4.0 and later. Earlier versions use &lt;code&gt;AmiVersion&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? releaseLabel,

  /// &lt;p&gt;Applies only when &lt;code&gt;CustomAmiID&lt;/code&gt; is used. Specifies the type of updates that the Amazon Linux AMI package repositories apply when an instance boots using the AMI.&lt;/p&gt;
  final pulumi.Input<RepoUpgradeOnBootEnumValueResponse?>? repoUpgradeOnBoot,

  /// &lt;p&gt;The AMI version requested for this cluster.&lt;/p&gt;
  final pulumi.Input<String?>? requestedAmiVersion,

  /// &lt;p&gt;The AMI version running on this cluster.&lt;/p&gt;
  final pulumi.Input<String?>? runningAmiVersion,

  /// &lt;p&gt;The way that individual Amazon EC2 instances terminate when an automatic scale-in activity occurs or an instance group is resized. &lt;code&gt;TERMINATE_AT_INSTANCE_HOUR&lt;/code&gt; indicates that Amazon EMR terminates nodes at the instance-hour boundary, regardless of when the request to terminate the instance was submitted. This option is only available with Amazon EMR 5.1.0 and later and is the default for clusters created using that version. &lt;code&gt;TERMINATE_AT_TASK_COMPLETION&lt;/code&gt; indicates that Amazon EMR adds nodes to a deny list and drains tasks from nodes before terminating the Amazon EC2 instances, regardless of the instance-hour boundary. With either behavior, Amazon EMR removes the least active nodes first and blocks instance termination if it could lead to HDFS corruption. &lt;code&gt;TERMINATE_AT_TASK_COMPLETION&lt;/code&gt; is available only in Amazon EMR releases 4.1.0 and later, and is the default for versions of Amazon EMR earlier than 5.1.0.&lt;/p&gt;
  final pulumi.Input<ScaleDownBehaviorEnumValueResponse?>? scaleDownBehavior,

  /// &lt;p&gt;The name of the security configuration applied to the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? securityConfiguration,

  /// &lt;p&gt;The IAM role that Amazon EMR assumes in order to access Amazon Web Services resources on your behalf.&lt;/p&gt;
  final pulumi.Input<String?>? serviceRole,

  /// &lt;p&gt;The current status details about the cluster.&lt;/p&gt;
  final pulumi.Input<EmrClusterStatusResponse?>? status,

  /// &lt;p&gt;Specifies the number of steps that can be executed concurrently.&lt;/p&gt;
  final pulumi.Input<int?>? stepConcurrencyLevel,

  /// &lt;p&gt;A list of tags associated with a cluster.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;Indicates whether Amazon EMR will lock the cluster to prevent the Amazon EC2 instances from being terminated by an API call or user intervention, or in the event of a cluster error.&lt;/p&gt;
  final pulumi.Input<bool?>? terminationProtected,

  /// &lt;p&gt;Indicates whether Amazon EMR should gracefully replace Amazon EC2 core instances that have degraded within the cluster.&lt;/p&gt;
  final pulumi.Input<bool?>? unhealthyNodeReplacement,

  /// &lt;p&gt;Indicates whether the cluster is visible to IAM principals in the Amazon Web Services account associated with the cluster. When &lt;code&gt;true&lt;/code&gt;, IAM principals in the Amazon Web Services account can perform Amazon EMR cluster actions on the cluster that their IAM policies allow. When &lt;code&gt;false&lt;/code&gt;, only the IAM principal that created the cluster and the Amazon Web Services account root user can perform Amazon EMR actions, regardless of IAM permissions policies attached to other IAM principals.&lt;/p&gt; &lt;p&gt;The default value is &lt;code&gt;true&lt;/code&gt; if a value is not provided when creating a cluster using the Amazon EMR API &lt;a&gt;RunJobFlow&lt;/a&gt; command, the CLI &lt;a href='https://docs.aws.amazon.com/cli/latest/reference/emr/create-cluster.html'&gt;create-cluster&lt;/a&gt; command, or the Amazon Web Services Management Console.&lt;/p&gt;
  final pulumi.Input<bool?>? visibleToAllUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationResponse>,
            List<Map<String, dynamic>>
          >(
            applications,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoScalingRole': ?autoScalingRole,
      'autoTerminate': ?autoTerminate,
      'clusterArn': ?clusterArn,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customAmiId': ?customAmiId,
      'ebsRootVolumeIops': ?ebsRootVolumeIops,
      'ebsRootVolumeSize': ?ebsRootVolumeSize,
      'ebsRootVolumeThroughput': ?ebsRootVolumeThroughput,
      'ec2InstanceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            Ec2InstanceAttributesResponse,
            Map<String, dynamic>
          >(ec2InstanceAttributes, (value) => value.toMap()),
      'id': ?id,
      'instanceCollectionType':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCollectionTypeEnumValueResponse,
            Map<String, dynamic>
          >(instanceCollectionType, (value) => value.toMap()),
      'kerberosAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            KerberosAttributesResponse,
            Map<String, dynamic>
          >(kerberosAttributes, (value) => value.toMap()),
      'logEncryptionKmsKeyId': ?logEncryptionKmsKeyId,
      'logUri': ?logUri,
      'masterPublicDnsName': ?masterPublicDnsName,
      'name': ?name,
      'normalizedInstanceHours': ?normalizedInstanceHours,
      'osReleaseLabel': ?osReleaseLabel,
      'outpostArn': ?outpostArn,
      'placementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlacementGroupConfigResponse>,
            List<Map<String, dynamic>>
          >(
            placementGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementGroupConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'releaseLabel': ?releaseLabel,
      'repoUpgradeOnBoot':
          ?pulumi.Input.mapOptionalInputValue<
            RepoUpgradeOnBootEnumValueResponse,
            Map<String, dynamic>
          >(repoUpgradeOnBoot, (value) => value.toMap()),
      'requestedAmiVersion': ?requestedAmiVersion,
      'runningAmiVersion': ?runningAmiVersion,
      'scaleDownBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleDownBehaviorEnumValueResponse,
            Map<String, dynamic>
          >(scaleDownBehavior, (value) => value.toMap()),
      'securityConfiguration': ?securityConfiguration,
      'serviceRole': ?serviceRole,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            EmrClusterStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'stepConcurrencyLevel': ?stepConcurrencyLevel,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'terminationProtected': ?terminationProtected,
      'unhealthyNodeReplacement': ?unhealthyNodeReplacement,
      'visibleToAllUsers': ?visibleToAllUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeObjectList(value, ApplicationResponse.fromMap),
      ),
      autoScalingRole: pulumi.decodeOptionalInput(
        map['autoScalingRole'],
        pulumi.decodeString,
      ),
      autoTerminate: pulumi.decodeOptionalInput(
        map['autoTerminate'],
        pulumi.decodeBool,
      ),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationResponse.fromMap),
      ),
      customAmiId: pulumi.decodeOptionalInput(
        map['customAmiId'],
        pulumi.decodeString,
      ),
      ebsRootVolumeIops: pulumi.decodeOptionalInput(
        map['ebsRootVolumeIops'],
        pulumi.decodeInt,
      ),
      ebsRootVolumeSize: pulumi.decodeOptionalInput(
        map['ebsRootVolumeSize'],
        pulumi.decodeInt,
      ),
      ebsRootVolumeThroughput: pulumi.decodeOptionalInput(
        map['ebsRootVolumeThroughput'],
        pulumi.decodeInt,
      ),
      ec2InstanceAttributes: pulumi.decodeOptionalObjectInput(
        map['ec2InstanceAttributes'],
        Ec2InstanceAttributesResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instanceCollectionType: pulumi.decodeOptionalObjectInput(
        map['instanceCollectionType'],
        InstanceCollectionTypeEnumValueResponse.fromMap,
      ),
      kerberosAttributes: pulumi.decodeOptionalObjectInput(
        map['kerberosAttributes'],
        KerberosAttributesResponse.fromMap,
      ),
      logEncryptionKmsKeyId: pulumi.decodeOptionalInput(
        map['logEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      logUri: pulumi.decodeOptionalInput(map['logUri'], pulumi.decodeString),
      masterPublicDnsName: pulumi.decodeOptionalInput(
        map['masterPublicDnsName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      normalizedInstanceHours: pulumi.decodeOptionalInput(
        map['normalizedInstanceHours'],
        pulumi.decodeInt,
      ),
      osReleaseLabel: pulumi.decodeOptionalInput(
        map['osReleaseLabel'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      placementGroups: pulumi.decodeOptionalInput(
        map['placementGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          PlacementGroupConfigResponse.fromMap,
        ),
      ),
      releaseLabel: pulumi.decodeOptionalInput(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
      repoUpgradeOnBoot: pulumi.decodeOptionalObjectInput(
        map['repoUpgradeOnBoot'],
        RepoUpgradeOnBootEnumValueResponse.fromMap,
      ),
      requestedAmiVersion: pulumi.decodeOptionalInput(
        map['requestedAmiVersion'],
        pulumi.decodeString,
      ),
      runningAmiVersion: pulumi.decodeOptionalInput(
        map['runningAmiVersion'],
        pulumi.decodeString,
      ),
      scaleDownBehavior: pulumi.decodeOptionalObjectInput(
        map['scaleDownBehavior'],
        ScaleDownBehaviorEnumValueResponse.fromMap,
      ),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        EmrClusterStatusResponse.fromMap,
      ),
      stepConcurrencyLevel: pulumi.decodeOptionalInput(
        map['stepConcurrencyLevel'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      terminationProtected: pulumi.decodeOptionalInput(
        map['terminationProtected'],
        pulumi.decodeBool,
      ),
      unhealthyNodeReplacement: pulumi.decodeOptionalInput(
        map['unhealthyNodeReplacement'],
        pulumi.decodeBool,
      ),
      visibleToAllUsers: pulumi.decodeOptionalInput(
        map['visibleToAllUsers'],
        pulumi.decodeBool,
      ),
    );
  }
}
