// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_group_alarm_configuration.dart';
import 'deployment_group_auto_rollback_configuration.dart';
import 'deployment_group_blue_green_deployment_config.dart';
import 'deployment_group_deployment_style.dart';
import 'deployment_group_ec2_tag_filter.dart';
import 'deployment_group_ec2_tag_set.dart';
import 'deployment_group_ecs_service.dart';
import 'deployment_group_load_balancer_info.dart';
import 'deployment_group_on_premises_instance_tag_filter.dart';
import 'deployment_group_trigger_configuration.dart';

/// Input properties used for looking up and filtering DeploymentGroup resources.
class const DeploymentGroupState({
  /// Configuration block of alarms associated with the deployment group (documented below).
  final pulumi.Input<DeploymentGroupAlarmConfiguration?>? alarmConfiguration,

  /// The name of the application.
  final pulumi.Input<String?>? appName,

  /// The ARN of the CodeDeploy deployment group.
  final pulumi.Input<String?>? arn,

  /// Configuration block of the automatic rollback configuration associated with the deployment group (documented below).
  final pulumi.Input<DeploymentGroupAutoRollbackConfiguration?>?
  autoRollbackConfiguration,

  /// Auto Scaling groups associated with the deployment group.
  final pulumi.Input<List<String>?>? autoscalingGroups,

  /// Configuration block of the blue/green deployment options for a deployment group (documented below).
  final pulumi.Input<DeploymentGroupBlueGreenDeploymentConfig?>?
  blueGreenDeploymentConfig,

  /// The destination platform type for the deployment.
  final pulumi.Input<String?>? computePlatform,

  /// The name of the group's deployment config. The default is "CodeDeployDefault.OneAtATime".
  final pulumi.Input<String?>? deploymentConfigName,

  /// The ID of the CodeDeploy deployment group.
  final pulumi.Input<String?>? deploymentGroupId,

  /// The name of the deployment group.
  final pulumi.Input<String?>? deploymentGroupName,

  /// Configuration block of the type of deployment, either in-place or blue/green, you want to run and whether to route deployment traffic behind a load balancer (documented below).
  final pulumi.Input<DeploymentGroupDeploymentStyle?>? deploymentStyle,

  /// Tag filters associated with the deployment group. See the AWS docs for details.
  final pulumi.Input<List<DeploymentGroupEc2TagFilter>?>? ec2TagFilters,

  /// Configuration block(s) of Tag filters associated with the deployment group, which are also referred to as tag groups (documented below). See the AWS docs for details.
  final pulumi.Input<List<DeploymentGroupEc2TagSet>?>? ec2TagSets,

  /// Configuration block(s) of the ECS services for a deployment group (documented below).
  final pulumi.Input<DeploymentGroupEcsService?>? ecsService,

  /// Single configuration block of the load balancer to use in a blue/green deployment (documented below).
  final pulumi.Input<DeploymentGroupLoadBalancerInfo?>? loadBalancerInfo,

  /// On premise tag filters associated with the group. See the AWS docs for details.
  final pulumi.Input<List<DeploymentGroupOnPremisesInstanceTagFilter>?>?
  onPremisesInstanceTagFilters,

  /// Configuration block of Indicates what happens when new Amazon EC2 instances are launched mid-deployment and do not receive the deployed application revision. Valid values are `UPDATE` and `IGNORE`. Defaults to `UPDATE`.
  final pulumi.Input<String?>? outdatedInstancesStrategy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The service role ARN that allows deployments.
  final pulumi.Input<String?>? serviceRoleArn,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Indicates whether the deployment group was configured to have CodeDeploy install a termination hook into an Auto Scaling group.
  final pulumi.Input<bool?>? terminationHookEnabled,

  /// Configuration block(s) of the triggers for the deployment group (documented below).
  final pulumi.Input<List<DeploymentGroupTriggerConfiguration>?>?
  triggerConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupAlarmConfiguration,
            Map<String, dynamic>
          >(alarmConfiguration, (value) => value.toMap()),
      'appName': ?appName,
      'arn': ?arn,
      'autoRollbackConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupAutoRollbackConfiguration,
            Map<String, dynamic>
          >(autoRollbackConfiguration, (value) => value.toMap()),
      'autoscalingGroups': ?autoscalingGroups,
      'blueGreenDeploymentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupBlueGreenDeploymentConfig,
            Map<String, dynamic>
          >(blueGreenDeploymentConfig, (value) => value.toMap()),
      'computePlatform': ?computePlatform,
      'deploymentConfigName': ?deploymentConfigName,
      'deploymentGroupId': ?deploymentGroupId,
      'deploymentGroupName': ?deploymentGroupName,
      'deploymentStyle':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupDeploymentStyle,
            Map<String, dynamic>
          >(deploymentStyle, (value) => value.toMap()),
      'ec2TagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupEc2TagFilter>,
            List<Map<String, dynamic>>
          >(
            ec2TagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupEc2TagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ec2TagSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupEc2TagSet>,
            List<Map<String, dynamic>>
          >(
            ec2TagSets,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupEc2TagSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ecsService':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupEcsService,
            Map<String, dynamic>
          >(ecsService, (value) => value.toMap()),
      'loadBalancerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupLoadBalancerInfo,
            Map<String, dynamic>
          >(loadBalancerInfo, (value) => value.toMap()),
      'onPremisesInstanceTagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupOnPremisesInstanceTagFilter>,
            List<Map<String, dynamic>>
          >(
            onPremisesInstanceTagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupOnPremisesInstanceTagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outdatedInstancesStrategy': ?outdatedInstancesStrategy,
      'region': ?region,
      'serviceRoleArn': ?serviceRoleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'terminationHookEnabled': ?terminationHookEnabled,
      'triggerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupTriggerConfiguration>,
            List<Map<String, dynamic>>
          >(
            triggerConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupTriggerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmConfiguration: pulumi.decodeOptionalObjectInput(
        map['alarmConfiguration'],
        DeploymentGroupAlarmConfiguration.fromMap,
      ),
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoRollbackConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoRollbackConfiguration'],
        DeploymentGroupAutoRollbackConfiguration.fromMap,
      ),
      autoscalingGroups: pulumi.decodeOptionalInput(
        map['autoscalingGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blueGreenDeploymentConfig: pulumi.decodeOptionalObjectInput(
        map['blueGreenDeploymentConfig'],
        DeploymentGroupBlueGreenDeploymentConfig.fromMap,
      ),
      computePlatform: pulumi.decodeOptionalInput(
        map['computePlatform'],
        pulumi.decodeString,
      ),
      deploymentConfigName: pulumi.decodeOptionalInput(
        map['deploymentConfigName'],
        pulumi.decodeString,
      ),
      deploymentGroupId: pulumi.decodeOptionalInput(
        map['deploymentGroupId'],
        pulumi.decodeString,
      ),
      deploymentGroupName: pulumi.decodeOptionalInput(
        map['deploymentGroupName'],
        pulumi.decodeString,
      ),
      deploymentStyle: pulumi.decodeOptionalObjectInput(
        map['deploymentStyle'],
        DeploymentGroupDeploymentStyle.fromMap,
      ),
      ec2TagFilters: pulumi.decodeOptionalInput(
        map['ec2TagFilters'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentGroupEc2TagFilter.fromMap),
      ),
      ec2TagSets: pulumi.decodeOptionalInput(
        map['ec2TagSets'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentGroupEc2TagSet.fromMap),
      ),
      ecsService: pulumi.decodeOptionalObjectInput(
        map['ecsService'],
        DeploymentGroupEcsService.fromMap,
      ),
      loadBalancerInfo: pulumi.decodeOptionalObjectInput(
        map['loadBalancerInfo'],
        DeploymentGroupLoadBalancerInfo.fromMap,
      ),
      onPremisesInstanceTagFilters: pulumi.decodeOptionalInput(
        map['onPremisesInstanceTagFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupOnPremisesInstanceTagFilter.fromMap,
        ),
      ),
      outdatedInstancesStrategy: pulumi.decodeOptionalInput(
        map['outdatedInstancesStrategy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRoleArn: pulumi.decodeOptionalInput(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminationHookEnabled: pulumi.decodeOptionalInput(
        map['terminationHookEnabled'],
        pulumi.decodeBool,
      ),
      triggerConfigurations: pulumi.decodeOptionalInput(
        map['triggerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupTriggerConfiguration.fromMap,
        ),
      ),
    );
  }
}
