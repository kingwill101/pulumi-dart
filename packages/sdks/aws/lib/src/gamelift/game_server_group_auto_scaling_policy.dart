// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'game_server_group_auto_scaling_policy_target_tracking_configuration.dart';

class const GameServerGroupAutoScalingPolicy({
  /// Length of time, in seconds, it takes for a new instance to start new game server processes and register with GameLift FleetIQ. Specifying a warm-up time can be useful, particularly with game servers that take a long time to start up, because it avoids prematurely starting new instances. Defaults to `60`.
  final pulumi.Input<int?>? estimatedInstanceWarmup,
  required final pulumi.Input<
    GameServerGroupAutoScalingPolicyTargetTrackingConfiguration
  >
  targetTrackingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedInstanceWarmup': ?estimatedInstanceWarmup,
      'targetTrackingConfiguration':
          pulumi.Input.mapInputValue<
            GameServerGroupAutoScalingPolicyTargetTrackingConfiguration,
            Map<String, dynamic>
          >(targetTrackingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedInstanceWarmup: pulumi.decodeOptionalInput(
        map['estimatedInstanceWarmup'],
        pulumi.decodeInt,
      ),
      targetTrackingConfiguration: pulumi.decodeObjectInput(
        map['targetTrackingConfiguration'],
        GameServerGroupAutoScalingPolicyTargetTrackingConfiguration.fromMap,
      ),
    );
  }
}
