import 'package:pulumi/pulumi.dart' as pulumi;

/// See https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_EnableMetricsCollection.html
enum Metric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGroupMinSize("GroupMinSize"),
  valueGroupMaxSize("GroupMaxSize"),
  valueGroupDesiredCapacity("GroupDesiredCapacity"),
  valueGroupInServiceInstances("GroupInServiceInstances"),
  valueGroupInServiceCapacity("GroupInServiceCapacity"),
  valueGroupPendingInstances("GroupPendingInstances"),
  valueGroupPendingCapacity("GroupPendingCapacity"),
  valueGroupStandbyInstances("GroupStandbyInstances"),
  valueGroupStandbyCapacity("GroupStandbyCapacity"),
  valueGroupTerminatingInstances("GroupTerminatingInstances"),
  valueGroupTerminatingCapacity("GroupTerminatingCapacity"),
  valueGroupTerminatingRetainedInstances("GroupTerminatingRetainedInstances"),
  valueGroupTerminatingRetainedCapacity("GroupTerminatingRetainedCapacity"),
  valueGroupTotalInstances("GroupTotalInstances"),
  valueGroupTotalCapacity("GroupTotalCapacity"),
  valueWarmPoolMinSize("WarmPoolMinSize"),
  valueWarmPoolDesiredCapacity("WarmPoolDesiredCapacity"),
  valueWarmPoolWarmedCapacity("WarmPoolWarmedCapacity"),
  valueWarmPoolPendingCapacity("WarmPoolPendingCapacity"),
  valueWarmPoolPendingRetainedCapacity("WarmPoolPendingRetainedCapacity"),
  valueWarmPoolTerminatingCapacity("WarmPoolTerminatingCapacity"),
  valueWarmPoolTerminatingRetainedCapacity(
    "WarmPoolTerminatingRetainedCapacity",
  ),
  valueWarmPoolTotalCapacity("WarmPoolTotalCapacity"),
  valueGroupAndWarmPoolDesiredCapacity("GroupAndWarmPoolDesiredCapacity"),
  valueGroupAndWarmPoolTotalCapacity("GroupAndWarmPoolTotalCapacity");

  static Metric fromValue(String value) => switch (value) {
    "GroupMinSize" => .valueGroupMinSize,
    "GroupMaxSize" => .valueGroupMaxSize,
    "GroupDesiredCapacity" => .valueGroupDesiredCapacity,
    "GroupInServiceInstances" => .valueGroupInServiceInstances,
    "GroupInServiceCapacity" => .valueGroupInServiceCapacity,
    "GroupPendingInstances" => .valueGroupPendingInstances,
    "GroupPendingCapacity" => .valueGroupPendingCapacity,
    "GroupStandbyInstances" => .valueGroupStandbyInstances,
    "GroupStandbyCapacity" => .valueGroupStandbyCapacity,
    "GroupTerminatingInstances" => .valueGroupTerminatingInstances,
    "GroupTerminatingCapacity" => .valueGroupTerminatingCapacity,
    "GroupTerminatingRetainedInstances" =>
      .valueGroupTerminatingRetainedInstances,
    "GroupTerminatingRetainedCapacity" =>
      .valueGroupTerminatingRetainedCapacity,
    "GroupTotalInstances" => .valueGroupTotalInstances,
    "GroupTotalCapacity" => .valueGroupTotalCapacity,
    "WarmPoolMinSize" => .valueWarmPoolMinSize,
    "WarmPoolDesiredCapacity" => .valueWarmPoolDesiredCapacity,
    "WarmPoolWarmedCapacity" => .valueWarmPoolWarmedCapacity,
    "WarmPoolPendingCapacity" => .valueWarmPoolPendingCapacity,
    "WarmPoolPendingRetainedCapacity" => .valueWarmPoolPendingRetainedCapacity,
    "WarmPoolTerminatingCapacity" => .valueWarmPoolTerminatingCapacity,
    "WarmPoolTerminatingRetainedCapacity" =>
      .valueWarmPoolTerminatingRetainedCapacity,
    "WarmPoolTotalCapacity" => .valueWarmPoolTotalCapacity,
    "GroupAndWarmPoolDesiredCapacity" => .valueGroupAndWarmPoolDesiredCapacity,
    "GroupAndWarmPoolTotalCapacity" => .valueGroupAndWarmPoolTotalCapacity,
    _ => throw ArgumentError('Unknown Metric value: $value'),
  };
}
