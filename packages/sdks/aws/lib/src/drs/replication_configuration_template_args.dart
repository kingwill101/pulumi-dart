// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_template_pit_policy.dart';
import 'replication_configuration_template_timeouts.dart';

/// {@template pulumi_drs_replication_configuration_template_replication_configuration_template_args_doc}
/// The set of arguments for ReplicationConfigurationTemplate.
/// {@endtemplate}
/// {@macro pulumi_drs_replication_configuration_template_replication_configuration_template_args_doc}
class const ReplicationConfigurationTemplateArgs({
  /// Whether to associate the default Elastic Disaster Recovery Security group with the Replication Configuration Template.
  required final pulumi.Input<bool> associateDefaultSecurityGroup,

  /// Whether to allow the AWS replication agent to automatically replicate newly added disks.
  final pulumi.Input<bool?>? autoReplicateNewDisks,

  /// Configure bandwidth throttling for the outbound data transfer rate of the Source Server in Mbps.
  required final pulumi.Input<int> bandwidthThrottling,

  /// Whether to create a Public IP for the Recovery Instance by default.
  required final pulumi.Input<bool> createPublicIp,

  /// Data plane routing mechanism that will be used for replication. Valid values are `PUBLIC_IP` and `PRIVATE_IP`.
  required final pulumi.Input<String> dataPlaneRouting,

  /// Staging Disk EBS volume type to be used during replication. Valid values are `GP2`, `GP3`, `ST1`, or `AUTO`.
  required final pulumi.Input<String> defaultLargeStagingDiskType,

  /// Type of EBS encryption to be used during replication. Valid values are `DEFAULT` and `CUSTOM`.
  required final pulumi.Input<String> ebsEncryption,

  /// ARN of the EBS encryption key to be used during replication.
  final pulumi.Input<String?>? ebsEncryptionKeyArn,

  /// Configuration block for Point in time (PIT) policy to manage snapshots taken during replication. See below.
  final pulumi.Input<List<ReplicationConfigurationTemplatePitPolicy>?>?
  pitPolicies,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Instance type to be used for the replication server.
  required final pulumi.Input<String> replicationServerInstanceType,

  /// Security group IDs that will be used by the replication server.
  required final pulumi.Input<List<String>> replicationServersSecurityGroupsIds,

  /// Subnet to be used by the replication staging area.
  required final pulumi.Input<String> stagingAreaSubnetId,

  /// Set of tags to be associated with all resources created in the replication staging area: EC2 replication server, EBS volumes, EBS snapshots, etc.
  required final pulumi.Input<Map<String, String>> stagingAreaTags,

  /// Set of tags to be associated with the Replication Configuration Template resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ReplicationConfigurationTemplateTimeouts?>? timeouts,

  /// Whether to use a dedicated Replication Server in the replication staging area.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<bool> useDedicatedReplicationServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      'autoReplicateNewDisks': ?autoReplicateNewDisks,
      'bandwidthThrottling': bandwidthThrottling,
      'createPublicIp': createPublicIp,
      'dataPlaneRouting': dataPlaneRouting,
      'defaultLargeStagingDiskType': defaultLargeStagingDiskType,
      'ebsEncryption': ebsEncryption,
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
      'replicationServerInstanceType': replicationServerInstanceType,
      'replicationServersSecurityGroupsIds':
          replicationServersSecurityGroupsIds,
      'stagingAreaSubnetId': stagingAreaSubnetId,
      'stagingAreaTags': stagingAreaTags,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationConfigurationTemplateTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associateDefaultSecurityGroup: pulumi.decodeInput(
        map['associateDefaultSecurityGroup'],
        pulumi.decodeBool,
      ),
      autoReplicateNewDisks: pulumi.decodeOptionalInput(
        map['autoReplicateNewDisks'],
        pulumi.decodeBool,
      ),
      bandwidthThrottling: pulumi.decodeInput(
        map['bandwidthThrottling'],
        pulumi.decodeInt,
      ),
      createPublicIp: pulumi.decodeInput(
        map['createPublicIp'],
        pulumi.decodeBool,
      ),
      dataPlaneRouting: pulumi.decodeInput(
        map['dataPlaneRouting'],
        pulumi.decodeString,
      ),
      defaultLargeStagingDiskType: pulumi.decodeInput(
        map['defaultLargeStagingDiskType'],
        pulumi.decodeString,
      ),
      ebsEncryption: pulumi.decodeInput(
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
      replicationServerInstanceType: pulumi.decodeInput(
        map['replicationServerInstanceType'],
        pulumi.decodeString,
      ),
      replicationServersSecurityGroupsIds: pulumi.decodeInput(
        map['replicationServersSecurityGroupsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stagingAreaSubnetId: pulumi.decodeInput(
        map['stagingAreaSubnetId'],
        pulumi.decodeString,
      ),
      stagingAreaTags: pulumi.decodeInput(
        map['stagingAreaTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ReplicationConfigurationTemplateTimeouts.fromMap,
      ),
      useDedicatedReplicationServer: pulumi.decodeInput(
        map['useDedicatedReplicationServer'],
        pulumi.decodeBool,
      ),
    );
  }
}
