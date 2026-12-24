// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_auto_termination_policy.dart';
import 'cluster_bootstrap_action.dart';
import 'cluster_core_instance_fleet.dart';
import 'cluster_core_instance_group.dart';
import 'cluster_ec2_attributes.dart';
import 'cluster_kerberos_attributes.dart';
import 'cluster_master_instance_fleet.dart';
import 'cluster_master_instance_group.dart';
import 'cluster_placement_group_config.dart';
import 'cluster_step.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// JSON string for selecting additional features such as adding proxy information. Note: Currently there is no API to retrieve the value of this argument after EMR cluster creation from provider, therefore the provider cannot detect drift from the actual EMR cluster if its value is changed outside the provider.
  final pulumi.Input<String?>? additionalInfo,

  /// A case-insensitive list of applications for Amazon EMR to install and configure when launching the cluster. For a list of applications available for each Amazon EMR release version, see the [Amazon EMR Release Guide](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-release-components.html).
  final pulumi.Input<List<String>?>? applications,

  /// ARN of the cluster.
  final pulumi.Input<String?>? arn,

  /// An auto-termination policy for an Amazon EMR cluster. An auto-termination policy defines the amount of idle time in seconds after which a cluster automatically terminates. See Auto Termination Policy Below.
  final pulumi.Input<ClusterAutoTerminationPolicy?>? autoTerminationPolicy,

  /// IAM role for automatic scaling policies. The IAM role provides permissions that the automatic scaling feature requires to launch and terminate EC2 instances in an instance group.
  final pulumi.Input<String?>? autoscalingRole,

  /// Ordered list of bootstrap actions that will be run before Hadoop is started on the cluster nodes. See below.
  final pulumi.Input<List<ClusterBootstrapAction>?>? bootstrapActions,
  final pulumi.Input<String?>? clusterState,

  /// List of configurations supplied for the EMR cluster you are creating, expressed as a string: an HTTP(S) URL to a JSON file, a path to a local `.json` file, or a raw JSON string. To supply configuration objects using Pulumi syntax instead, use `configurationsJson`. See [AWS Documentation](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-configure-apps.html) for more information.
  final pulumi.Input<String?>? configurations,

  /// JSON string for supplying list of configurations for the EMR cluster.
  ///
  /// &gt; **NOTE on `configurationsJson`:** If the `Configurations` value is empty then you should skip the `Configurations` field instead of providing an empty list as a value, `"Configurations": []`.
  ///
  ///
  /// ```typescript
  /// import * as pulumi from "@pulumi/pulumi";
  /// import * as aws from "@pulumi/aws";
  ///
  /// const cluster = new aws.emr.Cluster("cluster", {configurationsJson: `[
  /// {
  /// \\"Classification\\": \\"hadoop-env\\",
  /// \\"Configurations\\": [
  /// {
  /// \\"Classification\\": \\"export\\",
  /// \\"Properties\\": {
  /// \\"JAVA_HOME\\": \\"/usr/lib/jvm/java-1.8.0\\"
  /// }
  /// }
  /// ],
  /// \\"Properties\\": {}
  /// }
  /// ]
  /// `});
  /// ```
  /// ```python
  /// import pulumi
  /// import pulumi_aws as aws
  ///
  /// cluster = aws.emr.Cluster("cluster", configurations_json="""[
  /// {
  /// \"Classification\": \"hadoop-env\",
  /// \"Configurations\": [
  /// {
  /// \"Classification\": \"export\",
  /// \"Properties\": {
  /// \"JAVA_HOME\": \"/usr/lib/jvm/java-1.8.0\"
  /// }
  /// }
  /// ],
  /// \"Properties\": {}
  /// }
  /// ]
  /// """)
  /// ```
  /// ```csharp
  /// using System.Collections.Generic;
  /// using System.Linq;
  /// using Pulumi;
  /// using Aws = Pulumi.Aws;
  ///
  /// return await Deployment.RunAsync(() =>
  /// {
  ///     var cluster = new Aws.Emr.Cluster("cluster", new()
  ///     {
  ///         ConfigurationsJson = @"[
  /// {
  /// \""Classification\"": \""hadoop-env\"",
  /// \""Configurations\"": [
  /// {
  /// \""Classification\"": \""export\"",
  /// \""Properties\"": {
  /// \""JAVA_HOME\"": \""/usr/lib/jvm/java-1.8.0\""
  /// }
  /// }
  /// ],
  /// \""Properties\"": {}
  /// }
  /// ]
  /// ",
  ///     });
  ///
  /// });
  /// ```
  /// ```go
  /// package main
  ///
  /// import (
  /// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/emr"
  /// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
  /// )
  ///
  /// func main() {
  /// 	pulumi.Run(func(ctx *pulumi.Context) error {
  /// 		_, err := emr.NewCluster(ctx, "cluster", &emr.ClusterArgs{
  /// 			ConfigurationsJson: pulumi.String(`[
  /// {
  /// \"Classification\": \"hadoop-env\",
  /// \"Configurations\": [
  /// {
  /// \"Classification\": \"export\",
  /// \"Properties\": {
  /// \"JAVA_HOME\": \"/usr/lib/jvm/java-1.8.0\"
  /// }
  /// }
  /// ],
  /// \"Properties\": {}
  /// }
  /// ]
  /// `),
  /// 		})
  /// 		if err != nil {
  /// 			return err
  /// 		}
  /// 		return nil
  /// 	})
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
  /// resource "aws_emr_cluster" "cluster" {
  ///   lifecycle {
  ///     create_before_destroy = true
  ///   }
  ///   configurations_json = <<EOF
  /// [
  /// {
  /// \"Classification\": \"hadoop-env\",
  /// \"Configurations\": [
  /// {
  /// \"Classification\": \"export\",
  /// \"Properties\": {
  /// \"JAVA_HOME\": \"/usr/lib/jvm/java-1.8.0\"
  /// }
  /// }
  /// ],
  /// \"Properties\": {}
  /// }
  /// ]
  /// EOF
  ///
  /// }
  /// ```
  /// ```java
  /// package generated_program;
  ///
  /// import com.pulumi.Context;
  /// import com.pulumi.Pulumi;
  /// import com.pulumi.core.Output;
  /// import com.pulumi.aws.emr.Cluster;
  /// import com.pulumi.aws.emr.ClusterArgs;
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
  ///         var cluster = new Cluster("cluster", ClusterArgs.builder()
  ///             .configurationsJson("""
  /// [
  /// {
  /// \"Classification\": \"hadoop-env\",
  /// \"Configurations\": [
  /// {
  /// \"Classification\": \"export\",
  /// \"Properties\": {
  /// \"JAVA_HOME\": \"/usr/lib/jvm/java-1.8.0\"
  /// }
  /// }
  /// ],
  /// \"Properties\": {}
  /// }
  /// ]
  ///             """)
  ///             .build());
  ///
  ///     }
  /// }
  /// ```
  /// ```yaml
  /// resources:
  ///   cluster:
  ///     type: aws:emr:Cluster
  ///     properties:
  ///       configurationsJson: |
  ///         [
  ///         {
  ///         \"Classification\": \"hadoop-env\",
  ///         \"Configurations\": [
  ///         {
  ///         \"Classification\": \"export\",
  ///         \"Properties\": {
  ///         \"JAVA_HOME\": \"/usr/lib/jvm/java-1.8.0\"
  ///         }
  ///         }
  ///         ],
  ///         \"Properties\": {}
  ///         }
  ///         ]
  /// ```
  final pulumi.Input<String?>? configurationsJson,

  /// Configuration block to use an [Instance Fleet](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-instance-fleet.html) for the core node type. Cannot be specified if any `coreInstanceGroup` configuration blocks are set. Detailed below.
  final pulumi.Input<ClusterCoreInstanceFleet?>? coreInstanceFleet,

  /// Configuration block to use an [Instance Group](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-instance-group-configuration.html#emr-plan-instance-groups) for the [core node type](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-master-core-task-nodes.html#emr-plan-core).
  final pulumi.Input<ClusterCoreInstanceGroup?>? coreInstanceGroup,

  /// Custom Amazon Linux AMI for the cluster (instead of an EMR-owned AMI). Available in Amazon EMR version 5.7.0 and later.
  final pulumi.Input<String?>? customAmiId,

  /// Size in GiB of the EBS root device volume of the Linux AMI that is used for each EC2 instance. Available in Amazon EMR version 4.x and later.
  final pulumi.Input<int?>? ebsRootVolumeSize,

  /// Attributes for the EC2 instances running the job flow. See below.
  final pulumi.Input<ClusterEc2Attributes?>? ec2Attributes,

  /// Switch on/off run cluster with no steps or when all steps are complete (default is on)
  final pulumi.Input<bool?>? keepJobFlowAliveWhenNoSteps,

  /// Kerberos configuration for the cluster. See below.
  final pulumi.Input<ClusterKerberosAttributes?>? kerberosAttributes,

  /// List of [step states](https://docs.aws.amazon.com/emr/latest/APIReference/API_StepStatus.html) used to filter returned steps
  final pulumi.Input<List<String>?>? listStepsStates,

  /// AWS KMS customer master key (CMK) key ID or ARN used for encrypting log files. This attribute is only available with EMR version 5.30.0 and later, excluding EMR 6.0.0.
  final pulumi.Input<String?>? logEncryptionKmsKeyId,

  /// S3 bucket to write the log files of the job flow. If a value is not provided, logs are not created.
  final pulumi.Input<String?>? logUri,

  /// Configuration block to use an [Instance Fleet](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-instance-fleet.html) for the master node type. Cannot be specified if any `masterInstanceGroup` configuration blocks are set. Detailed below.
  final pulumi.Input<ClusterMasterInstanceFleet?>? masterInstanceFleet,

  /// Configuration block to use an [Instance Group](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-instance-group-configuration.html#emr-plan-instance-groups) for the [master node type](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-master-core-task-nodes.html#emr-plan-master).
  final pulumi.Input<ClusterMasterInstanceGroup?>? masterInstanceGroup,

  /// The DNS name of the master node. If the cluster is on a private subnet, this is the private DNS name. On a public subnet, this is the public DNS name.
  final pulumi.Input<String?>? masterPublicDns,

  /// Name of the job flow.
  final pulumi.Input<String?>? name,

  /// Amazon Linux release for all nodes in a cluster launch RunJobFlow request. If not specified, Amazon EMR uses the latest validated Amazon Linux release for cluster launch.
  final pulumi.Input<String?>? osReleaseLabel,

  /// The specified placement group configuration for an Amazon EMR cluster.
  final pulumi.Input<List<ClusterPlacementGroupConfig>?>? placementGroupConfigs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Release label for the Amazon EMR release.
  final pulumi.Input<String?>? releaseLabel,

  /// Way that individual Amazon EC2 instances terminate when an automatic scale-in activity occurs or an `instance group` is resized.
  final pulumi.Input<String?>? scaleDownBehavior,

  /// Security configuration name to attach to the EMR cluster. Only valid for EMR clusters with `releaseLabel` 4.8.0 or greater.
  final pulumi.Input<String?>? securityConfiguration,

  /// IAM role that will be assumed by the Amazon EMR service to access AWS resources.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceRole,

  /// Number of steps that can be executed concurrently. You can specify a maximum of 256 steps. Only valid for EMR clusters with `releaseLabel` 5.28.0 or greater (default is 1).
  final pulumi.Input<int?>? stepConcurrencyLevel,

  /// List of steps to run when creating the cluster. See below. It is highly recommended to utilize the lifecycle resource options block with `ignoreChanges` if other steps are being managed outside of this provider.
  final pulumi.Input<List<ClusterStep>?>? steps,

  /// list of tags to apply to the EMR Cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Switch on/off termination protection (default is `false`, except when using multiple master nodes). Before attempting to destroy the resource when termination protection is enabled, this configuration must be applied with its value set to `false`.
  final pulumi.Input<bool?>? terminationProtection,

  /// Whether whether Amazon EMR should gracefully replace core nodes that have degraded within the cluster. Default value is `false`.
  final pulumi.Input<bool?>? unhealthyNodeReplacement,

  /// Whether the job flow is visible to all IAM users of the AWS account associated with the job flow. Default value is `true`.
  ///
  /// **NOTE:** As per the [Amazon EMR API Reference](https://docs.aws.amazon.com/emr/latest/APIReference/API_RunJobFlow.html#EMR-RunJobFlow-request-VisibleToAllUsers), this argument is no longer supported. Do not set this argument, particularly to `false`, as it would lead to perpetual differences.
  final pulumi.Input<bool?>? visibleToAllUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo': ?additionalInfo,
      'applications': ?applications,
      'arn': ?arn,
      'autoTerminationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoTerminationPolicy,
            Map<String, dynamic>
          >(autoTerminationPolicy, (value) => value.toMap()),
      'autoscalingRole': ?autoscalingRole,
      'bootstrapActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterBootstrapAction>,
            List<Map<String, dynamic>>
          >(
            bootstrapActions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterBootstrapAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterState': ?clusterState,
      'configurations': ?configurations,
      'configurationsJson': ?configurationsJson,
      'coreInstanceFleet':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCoreInstanceFleet,
            Map<String, dynamic>
          >(coreInstanceFleet, (value) => value.toMap()),
      'coreInstanceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCoreInstanceGroup,
            Map<String, dynamic>
          >(coreInstanceGroup, (value) => value.toMap()),
      'customAmiId': ?customAmiId,
      'ebsRootVolumeSize': ?ebsRootVolumeSize,
      'ec2Attributes':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEc2Attributes,
            Map<String, dynamic>
          >(ec2Attributes, (value) => value.toMap()),
      'keepJobFlowAliveWhenNoSteps': ?keepJobFlowAliveWhenNoSteps,
      'kerberosAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKerberosAttributes,
            Map<String, dynamic>
          >(kerberosAttributes, (value) => value.toMap()),
      'listStepsStates': ?listStepsStates,
      'logEncryptionKmsKeyId': ?logEncryptionKmsKeyId,
      'logUri': ?logUri,
      'masterInstanceFleet':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMasterInstanceFleet,
            Map<String, dynamic>
          >(masterInstanceFleet, (value) => value.toMap()),
      'masterInstanceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMasterInstanceGroup,
            Map<String, dynamic>
          >(masterInstanceGroup, (value) => value.toMap()),
      'masterPublicDns': ?masterPublicDns,
      'name': ?name,
      'osReleaseLabel': ?osReleaseLabel,
      'placementGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterPlacementGroupConfig>,
            List<Map<String, dynamic>>
          >(
            placementGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterPlacementGroupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'releaseLabel': ?releaseLabel,
      'scaleDownBehavior': ?scaleDownBehavior,
      'securityConfiguration': ?securityConfiguration,
      'serviceRole': ?serviceRole,
      'stepConcurrencyLevel': ?stepConcurrencyLevel,
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<ClusterStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'terminationProtection': ?terminationProtection,
      'unhealthyNodeReplacement': ?unhealthyNodeReplacement,
      'visibleToAllUsers': ?visibleToAllUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeOptionalInput(
        map['additionalInfo'],
        pulumi.decodeString,
      ),
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoTerminationPolicy: pulumi.decodeOptionalObjectInput(
        map['autoTerminationPolicy'],
        ClusterAutoTerminationPolicy.fromMap,
      ),
      autoscalingRole: pulumi.decodeOptionalInput(
        map['autoscalingRole'],
        pulumi.decodeString,
      ),
      bootstrapActions: pulumi.decodeOptionalInput(
        map['bootstrapActions'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterBootstrapAction.fromMap),
      ),
      clusterState: pulumi.decodeOptionalInput(
        map['clusterState'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        pulumi.decodeString,
      ),
      configurationsJson: pulumi.decodeOptionalInput(
        map['configurationsJson'],
        pulumi.decodeString,
      ),
      coreInstanceFleet: pulumi.decodeOptionalObjectInput(
        map['coreInstanceFleet'],
        ClusterCoreInstanceFleet.fromMap,
      ),
      coreInstanceGroup: pulumi.decodeOptionalObjectInput(
        map['coreInstanceGroup'],
        ClusterCoreInstanceGroup.fromMap,
      ),
      customAmiId: pulumi.decodeOptionalInput(
        map['customAmiId'],
        pulumi.decodeString,
      ),
      ebsRootVolumeSize: pulumi.decodeOptionalInput(
        map['ebsRootVolumeSize'],
        pulumi.decodeInt,
      ),
      ec2Attributes: pulumi.decodeOptionalObjectInput(
        map['ec2Attributes'],
        ClusterEc2Attributes.fromMap,
      ),
      keepJobFlowAliveWhenNoSteps: pulumi.decodeOptionalInput(
        map['keepJobFlowAliveWhenNoSteps'],
        pulumi.decodeBool,
      ),
      kerberosAttributes: pulumi.decodeOptionalObjectInput(
        map['kerberosAttributes'],
        ClusterKerberosAttributes.fromMap,
      ),
      listStepsStates: pulumi.decodeOptionalInput(
        map['listStepsStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logEncryptionKmsKeyId: pulumi.decodeOptionalInput(
        map['logEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      logUri: pulumi.decodeOptionalInput(map['logUri'], pulumi.decodeString),
      masterInstanceFleet: pulumi.decodeOptionalObjectInput(
        map['masterInstanceFleet'],
        ClusterMasterInstanceFleet.fromMap,
      ),
      masterInstanceGroup: pulumi.decodeOptionalObjectInput(
        map['masterInstanceGroup'],
        ClusterMasterInstanceGroup.fromMap,
      ),
      masterPublicDns: pulumi.decodeOptionalInput(
        map['masterPublicDns'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osReleaseLabel: pulumi.decodeOptionalInput(
        map['osReleaseLabel'],
        pulumi.decodeString,
      ),
      placementGroupConfigs: pulumi.decodeOptionalInput(
        map['placementGroupConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterPlacementGroupConfig.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseLabel: pulumi.decodeOptionalInput(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
      scaleDownBehavior: pulumi.decodeOptionalInput(
        map['scaleDownBehavior'],
        pulumi.decodeString,
      ),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      stepConcurrencyLevel: pulumi.decodeOptionalInput(
        map['stepConcurrencyLevel'],
        pulumi.decodeInt,
      ),
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, ClusterStep.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminationProtection: pulumi.decodeOptionalInput(
        map['terminationProtection'],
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
