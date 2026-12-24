// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_template_pit_policy.dart';
import 'replication_configuration_template_timeouts.dart';

/// Input properties used for looking up and filtering ReplicationConfigurationTemplate resources.
class const ReplicationConfigurationTemplateState({
  /// Replication configuration template ARN.
  final pulumi.Input<String?>? arn,

  /// Whether to associate the default Elastic Disaster Recovery Security group with the Replication Configuration Template.
  final pulumi.Input<bool?>? associateDefaultSecurityGroup,

  /// Whether to allow the AWS replication agent to automatically replicate newly added disks.
  final pulumi.Input<bool?>? autoReplicateNewDisks,

  /// Configure bandwidth throttling for the outbound data transfer rate of the Source Server in Mbps.
  final pulumi.Input<int?>? bandwidthThrottling,

  /// Whether to create a Public IP for the Recovery Instance by default.
  final pulumi.Input<bool?>? createPublicIp,

  /// Data plane routing mechanism that will be used for replication. Valid values are `PUBLIC_IP` and `PRIVATE_IP`.
  final pulumi.Input<String?>? dataPlaneRouting,

  /// Staging Disk EBS volume type to be used during replication. Valid values are `GP2`, `GP3`, `ST1`, or `AUTO`.
  final pulumi.Input<String?>? defaultLargeStagingDiskType,

  /// Type of EBS encryption to be used during replication. Valid values are `DEFAULT` and `CUSTOM`.
  final pulumi.Input<String?>? ebsEncryption,

  /// ARN of the EBS encryption key to be used during replication.
  final pulumi.Input<String?>? ebsEncryptionKeyArn,

  /// Configuration block for Point in time (PIT) policy to manage snapshots taken during replication. See below.
  final pulumi.Input<List<ReplicationConfigurationTemplatePitPolicy>?>?
  pitPolicies,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Instance type to be used for the replication server.
  final pulumi.Input<String?>? replicationServerInstanceType,

  /// Security group IDs that will be used by the replication server.
  final pulumi.Input<List<String>?>? replicationServersSecurityGroupsIds,

  /// Subnet to be used by the replication staging area.
  final pulumi.Input<String?>? stagingAreaSubnetId,

  /// Set of tags to be associated with all resources created in the replication staging area: EC2 replication server, EBS volumes, EBS snapshots, etc.
  final pulumi.Input<Map<String, String>?>? stagingAreaTags,

  /// Set of tags to be associated with the Replication Configuration Template resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ReplicationConfigurationTemplateTimeouts?>? timeouts,

  /// Whether to use a dedicated Replication Server in the replication staging area.
  ///
  /// The following arguments are optional:
  final pulumi.Input<bool?>? useDedicatedReplicationServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associateDefaultSecurityGroup': ?associateDefaultSecurityGroup,
      'autoReplicateNewDisks': ?autoReplicateNewDisks,
      'bandwidthThrottling': ?bandwidthThrottling,
      'createPublicIp': ?createPublicIp,
      'dataPlaneRouting': ?dataPlaneRouting,
      'defaultLargeStagingDiskType': ?defaultLargeStagingDiskType,
      'ebsEncryption': ?ebsEncryption,
      'ebsEncryptionKeyArn': ?ebsEncryptionKeyArn,
      'pitPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicationConfigurationTemplatePitPolicy>,
            List<Map<String, dynamic>>
          >(
            pitPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationConfigurationTemplatePitPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'replicationServerInstanceType': ?replicationServerInstanceType,
      'replicationServersSecurityGroupsIds':
          ?replicationServersSecurityGroupsIds,
      'stagingAreaSubnetId': ?stagingAreaSubnetId,
      'stagingAreaTags': ?stagingAreaTags,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationConfigurationTemplateTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'useDedicatedReplicationServer': ?useDedicatedReplicationServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associateDefaultSecurityGroup: pulumi.decodeOptionalInput(
        map['associateDefaultSecurityGroup'],
        pulumi.decodeBool,
      ),
      autoReplicateNewDisks: pulumi.decodeOptionalInput(
        map['autoReplicateNewDisks'],
        pulumi.decodeBool,
      ),
      bandwidthThrottling: pulumi.decodeOptionalInput(
        map['bandwidthThrottling'],
        pulumi.decodeInt,
      ),
      createPublicIp: pulumi.decodeOptionalInput(
        map['createPublicIp'],
        pulumi.decodeBool,
      ),
      dataPlaneRouting: pulumi.decodeOptionalInput(
        map['dataPlaneRouting'],
        pulumi.decodeString,
      ),
      defaultLargeStagingDiskType: pulumi.decodeOptionalInput(
        map['defaultLargeStagingDiskType'],
        pulumi.decodeString,
      ),
      ebsEncryption: pulumi.decodeOptionalInput(
        map['ebsEncryption'],
        pulumi.decodeString,
      ),
      ebsEncryptionKeyArn: pulumi.decodeOptionalInput(
        map['ebsEncryptionKeyArn'],
        pulumi.decodeString,
      ),
      pitPolicies: pulumi.decodeOptionalInput(
        map['pitPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationConfigurationTemplatePitPolicy.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationServerInstanceType: pulumi.decodeOptionalInput(
        map['replicationServerInstanceType'],
        pulumi.decodeString,
      ),
      replicationServersSecurityGroupsIds: pulumi.decodeOptionalInput(
        map['replicationServersSecurityGroupsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stagingAreaSubnetId: pulumi.decodeOptionalInput(
        map['stagingAreaSubnetId'],
        pulumi.decodeString,
      ),
      stagingAreaTags: pulumi.decodeOptionalInput(
        map['stagingAreaTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ReplicationConfigurationTemplateTimeouts.fromMap,
      ),
      useDedicatedReplicationServer: pulumi.decodeOptionalInput(
        map['useDedicatedReplicationServer'],
        pulumi.decodeBool,
      ),
    );
  }
}
