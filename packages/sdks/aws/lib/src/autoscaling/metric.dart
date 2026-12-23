import 'package:pulumi/pulumi.dart' as pulumi;

/// See https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_EnableMetricsCollection.html
enum Metric implements pulumi.PulumiEnum<String> {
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
  valueWarmPoolTerminatingRetainedCapacity("WarmPoolTerminatingRetainedCapacity"),
  valueWarmPoolTotalCapacity("WarmPoolTotalCapacity"),
  valueGroupAndWarmPoolDesiredCapacity("GroupAndWarmPoolDesiredCapacity"),
  valueGroupAndWarmPoolTotalCapacity("GroupAndWarmPoolTotalCapacity");

  const Metric(this.wireValue);
  @override
  final String wireValue;

  static Metric fromValue(String value) {
    for (final item in Metric.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown Metric value: $value');
  }
}
