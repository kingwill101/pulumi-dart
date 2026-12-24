// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'game_server_group_auto_scaling_policy.dart';
import 'game_server_group_instance_definition.dart';
import 'game_server_group_launch_template.dart';

/// Input properties used for looking up and filtering GameServerGroup resources.
class const GameServerGroupState({
  /// ARN of the GameLift Game Server Group.
  final pulumi.Input<String?>? arn,

  /// ARN of the created EC2 Auto Scaling group.
  final pulumi.Input<String?>? autoScalingGroupArn,
  final pulumi.Input<GameServerGroupAutoScalingPolicy?>? autoScalingPolicy,

  /// How GameLift FleetIQ balances the use of Spot Instances and On-Demand Instances. Valid values: `SPOT_ONLY`, `SPOT_PREFERRED`, `ON_DEMAND_ONLY`. Defaults to `SPOT_PREFERRED`.
  final pulumi.Input<String?>? balancingStrategy,

  /// Name of the game server group. This value is used to generate unique ARN identifiers for the EC2 Auto Scaling group and the GameLift FleetIQ game server group.
  final pulumi.Input<String?>? gameServerGroupName,

  /// Whether instances in the game server group are protected from early termination. Unprotected instances that have active game servers running might be terminated during a scale-down event, causing players to be dropped from the game. Protected instances cannot be terminated while there are active game servers running except in the event of a forced game server group deletion. Valid values: `NO_PROTECTION`, `FULL_PROTECTION`. Defaults to `NO_PROTECTION`.
  final pulumi.Input<String?>? gameServerProtectionPolicy,
  final pulumi.Input<List<GameServerGroupInstanceDefinition>?>?
  instanceDefinitions,
  final pulumi.Input<GameServerGroupLaunchTemplate?>? launchTemplate,

  /// Maximum number of instances allowed in the EC2 Auto Scaling group. During automatic scaling events, GameLift FleetIQ and EC2 do not scale up the group above this maximum.
  final pulumi.Input<int?>? maxSize,

  /// Minimum number of instances allowed in the EC2 Auto Scaling group. During automatic scaling events, GameLift FleetIQ and EC2 do not scale down the group below this minimum.
  final pulumi.Input<int?>? minSize,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for an IAM role that allows Amazon GameLift to access your EC2 Auto Scaling groups.
  final pulumi.Input<String?>? roleArn,

  /// Key-value map of resource tags
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// List of VPC subnets to use with instances in the game server group. By default, all GameLift FleetIQ-supported Availability Zones are used.
  final pulumi.Input<List<String>?>? vpcSubnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoScalingGroupArn': ?autoScalingGroupArn,
      'autoScalingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GameServerGroupAutoScalingPolicy,
            Map<String, dynamic>
          >(autoScalingPolicy, (value) => value.toMap()),
      'balancingStrategy': ?balancingStrategy,
      'gameServerGroupName': ?gameServerGroupName,
      'gameServerProtectionPolicy': ?gameServerProtectionPolicy,
      'instanceDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GameServerGroupInstanceDefinition>,
            List<Map<String, dynamic>>
          >(
            instanceDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  GameServerGroupInstanceDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            GameServerGroupLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcSubnets': ?vpcSubnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoScalingGroupArn: pulumi.decodeOptionalInput(
        map['autoScalingGroupArn'],
        pulumi.decodeString,
      ),
      autoScalingPolicy: pulumi.decodeOptionalObjectInput(
        map['autoScalingPolicy'],
        GameServerGroupAutoScalingPolicy.fromMap,
      ),
      balancingStrategy: pulumi.decodeOptionalInput(
        map['balancingStrategy'],
        pulumi.decodeString,
      ),
      gameServerGroupName: pulumi.decodeOptionalInput(
        map['gameServerGroupName'],
        pulumi.decodeString,
      ),
      gameServerProtectionPolicy: pulumi.decodeOptionalInput(
        map['gameServerProtectionPolicy'],
        pulumi.decodeString,
      ),
      instanceDefinitions: pulumi.decodeOptionalInput(
        map['instanceDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GameServerGroupInstanceDefinition.fromMap,
        ),
      ),
      launchTemplate: pulumi.decodeOptionalObjectInput(
        map['launchTemplate'],
        GameServerGroupLaunchTemplate.fromMap,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSubnets: pulumi.decodeOptionalInput(
        map['vpcSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
