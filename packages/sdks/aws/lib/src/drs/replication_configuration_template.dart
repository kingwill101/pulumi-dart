import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_template_args.dart';
import 'replication_configuration_template_pit_policy.dart';
import 'replication_configuration_template_state.dart';
import 'replication_configuration_template_timeouts.dart';

/// Provides an Elastic Disaster Recovery replication configuration template resource. Before using DRS, your account must be [initialized](https://docs.aws.amazon.com/drs/latest/userguide/getting-started-initializing.html).
///
/// &gt; **NOTE:** Your configuration must use the PIT policy shown in the basic configuration due to AWS rules. The only value that you can change is the `retentionDuration` of `ruleId` 3.
///
/// ## Example Usage
///
/// ### Basic configuration
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.drs.ReplicationConfigurationTemplate("example", {
///     pitPolicies: [
///         {
///             enabled: true,
///             interval: 10,
///             retentionDuration: 60,
///             units: "MINUTE",
///             ruleId: 1,
///         },
///         {
///             enabled: true,
///             interval: 1,
///             retentionDuration: 24,
///             units: "HOUR",
///             ruleId: 2,
///         },
///         {
///             enabled: true,
///             interval: 1,
///             retentionDuration: 3,
///             units: "DAY",
///             ruleId: 3,
///         },
///     ],
///     associateDefaultSecurityGroup: false,
///     bandwidthThrottling: 12,
///     createPublicIp: false,
///     dataPlaneRouting: "PRIVATE_IP",
///     defaultLargeStagingDiskType: "GP2",
///     ebsEncryption: "DEFAULT",
///     ebsEncryptionKeyArn: "arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab",
///     replicationServerInstanceType: "t3.small",
///     replicationServersSecurityGroupsIds: exampleAwsSecurityGroup.map(__item => __item.id),
///     stagingAreaSubnetId: exampleAwsSubnet.id,
///     useDedicatedReplicationServer: false,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.drs.ReplicationConfigurationTemplate("example",
///     pit_policies=[
///         {
///             "enabled": True,
///             "interval": 10,
///             "retention_duration": 60,
///             "units": "MINUTE",
///             "rule_id": 1,
///         },
///         {
///             "enabled": True,
///             "interval": 1,
///             "retention_duration": 24,
///             "units": "HOUR",
///             "rule_id": 2,
///         },
///         {
///             "enabled": True,
///             "interval": 1,
///             "retention_duration": 3,
///             "units": "DAY",
///             "rule_id": 3,
///         },
///     ],
///     associate_default_security_group=False,
///     bandwidth_throttling=12,
///     create_public_ip=False,
///     data_plane_routing="PRIVATE_IP",
///     default_large_staging_disk_type="GP2",
///     ebs_encryption="DEFAULT",
///     ebs_encryption_key_arn="arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab",
///     replication_server_instance_type="t3.small",
///     replication_servers_security_groups_ids=[__item["id"] for __item in example_aws_security_group],
///     staging_area_subnet_id=example_aws_subnet["id"],
///     use_dedicated_replication_server=False)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Drs.ReplicationConfigurationTemplate("example", new()
///     {
///         PitPolicies = new[]
///         {
///             new Aws.Drs.Inputs.ReplicationConfigurationTemplatePitPolicyArgs
///             {
///                 Enabled = true,
///                 Interval = 10,
///                 RetentionDuration = 60,
///                 Units = "MINUTE",
///                 RuleId = 1,
///             },
///             new Aws.Drs.Inputs.ReplicationConfigurationTemplatePitPolicyArgs
///             {
///                 Enabled = true,
///                 Interval = 1,
///                 RetentionDuration = 24,
///                 Units = "HOUR",
///                 RuleId = 2,
///             },
///             new Aws.Drs.Inputs.ReplicationConfigurationTemplatePitPolicyArgs
///             {
///                 Enabled = true,
///                 Interval = 1,
///                 RetentionDuration = 3,
///                 Units = "DAY",
///                 RuleId = 3,
///             },
///         },
///         AssociateDefaultSecurityGroup = false,
///         BandwidthThrottling = 12,
///         CreatePublicIp = false,
///         DataPlaneRouting = "PRIVATE_IP",
///         DefaultLargeStagingDiskType = "GP2",
///         EbsEncryption = "DEFAULT",
///         EbsEncryptionKeyArn = "arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab",
///         ReplicationServerInstanceType = "t3.small",
///         ReplicationServersSecurityGroupsIds = exampleAwsSecurityGroup.Select(__item => __item.Id).ToList(),
///         StagingAreaSubnetId = exampleAwsSubnet.Id,
///         UseDedicatedReplicationServer = false,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/drs"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
/// func main() {
/// pulumi.Run(func(ctx *pulumi.Context) error {
/// var splat0 []interface{}
/// for _, val0 := range exampleAwsSecurityGroup {
/// splat0 = append(splat0, val0.(map[string]interface{})["id"])
/// }
/// _, err := drs.NewReplicationConfigurationTemplate(ctx, "example", &drs.ReplicationConfigurationTemplateArgs{
/// PitPolicies: drs.ReplicationConfigurationTemplatePitPolicyArray{
/// &drs.ReplicationConfigurationTemplatePitPolicyArgs{
/// Enabled: pulumi.Bool(true),
/// Interval: pulumi.Int(10),
/// RetentionDuration: pulumi.Int(60),
/// Units: pulumi.String("MINUTE"),
/// RuleId: pulumi.Int(1),
/// },
/// &drs.ReplicationConfigurationTemplatePitPolicyArgs{
/// Enabled: pulumi.Bool(true),
/// Interval: pulumi.Int(1),
/// RetentionDuration: pulumi.Int(24),
/// Units: pulumi.String("HOUR"),
/// RuleId: pulumi.Int(2),
/// },
/// &drs.ReplicationConfigurationTemplatePitPolicyArgs{
/// Enabled: pulumi.Bool(true),
/// Interval: pulumi.Int(1),
/// RetentionDuration: pulumi.Int(3),
/// Units: pulumi.String("DAY"),
/// RuleId: pulumi.Int(3),
/// },
/// },
/// AssociateDefaultSecurityGroup: pulumi.Bool(false),
/// BandwidthThrottling: pulumi.Int(12),
/// CreatePublicIp: pulumi.Bool(false),
/// DataPlaneRouting: pulumi.String("PRIVATE_IP"),
/// DefaultLargeStagingDiskType: pulumi.String("GP2"),
/// EbsEncryption: pulumi.String("DEFAULT"),
/// EbsEncryptionKeyArn: pulumi.String("arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"),
/// ReplicationServerInstanceType: pulumi.String("t3.small"),
/// ReplicationServersSecurityGroupsIds: toPulumiArray(splat0),
/// StagingAreaSubnetId: pulumi.Any(exampleAwsSubnet.Id),
/// UseDedicatedReplicationServer: pulumi.Bool(false),
/// })
/// if err != nil {
/// return err
/// }
/// return nil
/// })
/// }
/// func toPulumiArray(arr []) pulumi.Array {
/// var pulumiArr pulumi.Array
/// for _, v := range arr {
/// pulumiArr = append(pulumiArr, pulumi.(v))
/// }
/// return pulumiArr
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_drs_replication_configuration_template" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   pit_policy {
///     enabled            = true
///     interval           = 10
///     retention_duration = 60
///     units              = "MINUTE"
///     rule_id            = 1
///   }
///   pit_policy {
///     enabled            = true
///     interval           = 1
///     retention_duration = 24
///     units              = "HOUR"
///     rule_id            = 2
///   }
///   pit_policy {
///     enabled            = true
///     interval           = 1
///     retention_duration = 3
///     units              = "DAY"
///     rule_id            = 3
///   }
///   associate_default_security_group        = false
///   bandwidth_throttling                    = 12
///   create_public_ip                        = false
///   data_plane_routing                      = "PRIVATE_IP"
///   default_large_staging_disk_type         = "GP2"
///   ebs_encryption                          = "DEFAULT"
///   ebs_encryption_key_arn                  = "arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"
///   replication_server_instance_type        = "t3.small"
///   replication_servers_security_groups_ids = exampleAwsSecurityGroup[*].id
///   staging_area_subnet_id                  = exampleAwsSubnet.id
///   use_dedicated_replication_server        = false
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.drs.ReplicationConfigurationTemplate;
/// import com.pulumi.aws.drs.ReplicationConfigurationTemplateArgs;
/// import com.pulumi.aws.drs.inputs.ReplicationConfigurationTemplatePitPolicyArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new ReplicationConfigurationTemplate("example", ReplicationConfigurationTemplateArgs.builder()
///             .pitPolicies(
///                 ReplicationConfigurationTemplatePitPolicyArgs.builder()
///                     .enabled(true)
///                     .interval(10)
///                     .retentionDuration(60)
///                     .units("MINUTE")
///                     .ruleId(1)
///                     .build(),
///                 ReplicationConfigurationTemplatePitPolicyArgs.builder()
///                     .enabled(true)
///                     .interval(1)
///                     .retentionDuration(24)
///                     .units("HOUR")
///                     .ruleId(2)
///                     .build(),
///                 ReplicationConfigurationTemplatePitPolicyArgs.builder()
///                     .enabled(true)
///                     .interval(1)
///                     .retentionDuration(3)
///                     .units("DAY")
///                     .ruleId(3)
///                     .build())
///             .associateDefaultSecurityGroup(false)
///             .bandwidthThrottling(12)
///             .createPublicIp(false)
///             .dataPlaneRouting("PRIVATE_IP")
///             .defaultLargeStagingDiskType("GP2")
///             .ebsEncryption("DEFAULT")
///             .ebsEncryptionKeyArn("arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab")
///             .replicationServerInstanceType("t3.small")
///             .replicationServersSecurityGroupsIds(exampleAwsSecurityGroup.stream().map(element -> element.get("id")).collect(toList()))
///             .stagingAreaSubnetId(exampleAwsSubnet.get("id"))
///             .useDedicatedReplicationServer(false)
///             .build());
///
///     }
/// }
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import DRS Replication Configuration Template using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:drs/replicationConfigurationTemplate:ReplicationConfigurationTemplate example templateid
/// ```
class ReplicationConfigurationTemplate extends pulumi.CustomResource {
  /// Replication configuration template ARN.
  late final pulumi.Output<String> arn;

  /// Whether to associate the default Elastic Disaster Recovery Security group with the Replication Configuration Template.
  late final pulumi.Output<bool> associateDefaultSecurityGroup;

  /// Whether to allow the AWS replication agent to automatically replicate newly added disks.
  late final pulumi.Output<bool> autoReplicateNewDisks;

  /// Configure bandwidth throttling for the outbound data transfer rate of the Source Server in Mbps.
  late final pulumi.Output<int> bandwidthThrottling;

  /// Whether to create a Public IP for the Recovery Instance by default.
  late final pulumi.Output<bool> createPublicIp;

  /// Data plane routing mechanism that will be used for replication. Valid values are `PUBLIC_IP` and `PRIVATE_IP`.
  late final pulumi.Output<String> dataPlaneRouting;

  /// Staging Disk EBS volume type to be used during replication. Valid values are `GP2`, `GP3`, `ST1`, or `AUTO`.
  late final pulumi.Output<String> defaultLargeStagingDiskType;

  /// Type of EBS encryption to be used during replication. Valid values are `DEFAULT` and `CUSTOM`.
  late final pulumi.Output<String> ebsEncryption;

  /// ARN of the EBS encryption key to be used during replication.
  late final pulumi.Output<String?> ebsEncryptionKeyArn;

  /// Configuration block for Point in time (PIT) policy to manage snapshots taken during replication. See below.
  late final pulumi.Output<List<ReplicationConfigurationTemplatePitPolicy>?>
  pitPolicies;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Instance type to be used for the replication server.
  late final pulumi.Output<String> replicationServerInstanceType;

  /// Security group IDs that will be used by the replication server.
  late final pulumi.Output<List<String>> replicationServersSecurityGroupsIds;

  /// Subnet to be used by the replication staging area.
  late final pulumi.Output<String> stagingAreaSubnetId;

  /// Set of tags to be associated with all resources created in the replication staging area: EC2 replication server, EBS volumes, EBS snapshots, etc.
  late final pulumi.Output<Map<String, String>> stagingAreaTags;

  /// Set of tags to be associated with the Replication Configuration Template resource.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  late final pulumi.Output<ReplicationConfigurationTemplateTimeouts?> timeouts;

  /// Whether to use a dedicated Replication Server in the replication staging area.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<bool> useDedicatedReplicationServer;

  /// Creates a new [ReplicationConfigurationTemplate].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ReplicationConfigurationTemplate]. {@macro pulumi_drs_replication_configuration_template_replication_configuration_template_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ReplicationConfigurationTemplate(
    String name, {
    ReplicationConfigurationTemplateArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:drs/replicationConfigurationTemplate:ReplicationConfigurationTemplate',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    associateDefaultSecurityGroup = registerOutput<bool>(
      'associateDefaultSecurityGroup',
    );
    autoReplicateNewDisks = registerOutput<bool>('autoReplicateNewDisks');
    bandwidthThrottling = registerOutput<int>('bandwidthThrottling');
    createPublicIp = registerOutput<bool>('createPublicIp');
    dataPlaneRouting = registerOutput<String>('dataPlaneRouting');
    defaultLargeStagingDiskType = registerOutput<String>(
      'defaultLargeStagingDiskType',
    );
    ebsEncryption = registerOutput<String>('ebsEncryption');
    ebsEncryptionKeyArn = registerOutput<String?>('ebsEncryptionKeyArn');
    pitPolicies =
        registerOutput<List<ReplicationConfigurationTemplatePitPolicy>?>(
          'pitPolicies',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ReplicationConfigurationTemplatePitPolicy.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    replicationServerInstanceType = registerOutput<String>(
      'replicationServerInstanceType',
    );
    replicationServersSecurityGroupsIds = registerOutput<List<String>>(
      'replicationServersSecurityGroupsIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    stagingAreaSubnetId = registerOutput<String>('stagingAreaSubnetId');
    stagingAreaTags = registerOutput<Map<String, String>>(
      'stagingAreaTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeouts = registerOutput<ReplicationConfigurationTemplateTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ReplicationConfigurationTemplateTimeouts.fromMap,
      ),
    );
    useDedicatedReplicationServer = registerOutput<bool>(
      'useDedicatedReplicationServer',
    );
  }

  /// Gets an existing [ReplicationConfigurationTemplate] resource's state with the given [name] and [id].
  static ReplicationConfigurationTemplate get(
    String name,
    pulumi.Input<String> id, {
    ReplicationConfigurationTemplateState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ReplicationConfigurationTemplate._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ReplicationConfigurationTemplate._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:drs/replicationConfigurationTemplate:ReplicationConfigurationTemplate',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    associateDefaultSecurityGroup = registerOutput<bool>(
      'associateDefaultSecurityGroup',
    );
    autoReplicateNewDisks = registerOutput<bool>('autoReplicateNewDisks');
    bandwidthThrottling = registerOutput<int>('bandwidthThrottling');
    createPublicIp = registerOutput<bool>('createPublicIp');
    dataPlaneRouting = registerOutput<String>('dataPlaneRouting');
    defaultLargeStagingDiskType = registerOutput<String>(
      'defaultLargeStagingDiskType',
    );
    ebsEncryption = registerOutput<String>('ebsEncryption');
    ebsEncryptionKeyArn = registerOutput<String?>('ebsEncryptionKeyArn');
    pitPolicies =
        registerOutput<List<ReplicationConfigurationTemplatePitPolicy>?>(
          'pitPolicies',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ReplicationConfigurationTemplatePitPolicy.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    replicationServerInstanceType = registerOutput<String>(
      'replicationServerInstanceType',
    );
    replicationServersSecurityGroupsIds = registerOutput<List<String>>(
      'replicationServersSecurityGroupsIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    stagingAreaSubnetId = registerOutput<String>('stagingAreaSubnetId');
    stagingAreaTags = registerOutput<Map<String, String>>(
      'stagingAreaTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeouts = registerOutput<ReplicationConfigurationTemplateTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ReplicationConfigurationTemplateTimeouts.fromMap,
      ),
    );
    useDedicatedReplicationServer = registerOutput<bool>(
      'useDedicatedReplicationServer',
    );
  }

  /// Creates a typed reference to an existing [ReplicationConfigurationTemplate] resource.
  ReplicationConfigurationTemplate.reference(String urn)
    : super(
        'aws:drs/replicationConfigurationTemplate:ReplicationConfigurationTemplate',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    associateDefaultSecurityGroup = registerOutput<bool>(
      'associateDefaultSecurityGroup',
    );
    autoReplicateNewDisks = registerOutput<bool>('autoReplicateNewDisks');
    bandwidthThrottling = registerOutput<int>('bandwidthThrottling');
    createPublicIp = registerOutput<bool>('createPublicIp');
    dataPlaneRouting = registerOutput<String>('dataPlaneRouting');
    defaultLargeStagingDiskType = registerOutput<String>(
      'defaultLargeStagingDiskType',
    );
    ebsEncryption = registerOutput<String>('ebsEncryption');
    ebsEncryptionKeyArn = registerOutput<String?>('ebsEncryptionKeyArn');
    pitPolicies =
        registerOutput<List<ReplicationConfigurationTemplatePitPolicy>?>(
          'pitPolicies',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ReplicationConfigurationTemplatePitPolicy.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    replicationServerInstanceType = registerOutput<String>(
      'replicationServerInstanceType',
    );
    replicationServersSecurityGroupsIds = registerOutput<List<String>>(
      'replicationServersSecurityGroupsIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    stagingAreaSubnetId = registerOutput<String>('stagingAreaSubnetId');
    stagingAreaTags = registerOutput<Map<String, String>>(
      'stagingAreaTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeouts = registerOutput<ReplicationConfigurationTemplateTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ReplicationConfigurationTemplateTimeouts.fromMap,
      ),
    );
    useDedicatedReplicationServer = registerOutput<bool>(
      'useDedicatedReplicationServer',
    );
  }
}
