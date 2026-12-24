// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderAutoScalingGroupProviderManagedScaling({
  /// Period of time, in seconds, after a newly launched Amazon EC2 instance can contribute to CloudWatch metrics for Auto Scaling group. If this parameter is omitted, the default value of 300 seconds is used.
  ///
  /// For more information on how the instance warmup period contributes to managed scale-out behavior, see [Control the instances Amazon ECS terminates](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/managed-termination-protection.html) in the _Amazon Elastic Container Service Developer Guide_.
  final pulumi.Input<int?>? instanceWarmupPeriod,

  /// Maximum step adjustment size. A number between 1 and 10,000.
  final pulumi.Input<int?>? maximumScalingStepSize,

  /// Minimum step adjustment size. A number between 1 and 10,000.
  final pulumi.Input<int?>? minimumScalingStepSize,

  /// Whether auto scaling is managed by ECS. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? status,

  /// Target utilization for the capacity provider. A number between 1 and 100.
  final pulumi.Input<int?>? targetCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceWarmupPeriod': ?instanceWarmupPeriod,
      'maximumScalingStepSize': ?maximumScalingStepSize,
      'minimumScalingStepSize': ?minimumScalingStepSize,
      'status': ?status,
      'targetCapacity': ?targetCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceWarmupPeriod: pulumi.decodeOptionalInput(
        map['instanceWarmupPeriod'],
        pulumi.decodeInt,
      ),
      maximumScalingStepSize: pulumi.decodeOptionalInput(
        map['maximumScalingStepSize'],
        pulumi.decodeInt,
      ),
      minimumScalingStepSize: pulumi.decodeOptionalInput(
        map['minimumScalingStepSize'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targetCapacity: pulumi.decodeOptionalInput(
        map['targetCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
