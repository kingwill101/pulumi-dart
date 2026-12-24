// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_network_performance_metric_subscription_vpc_network_performance_metric_subscription_args_doc}
/// The set of arguments for VpcNetworkPerformanceMetricSubscription.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_network_performance_metric_subscription_vpc_network_performance_metric_subscription_args_doc}
class const VpcNetworkPerformanceMetricSubscriptionArgs({
  /// Target Region or Availability Zone that the metric subscription is enabled for. For example, `eu-west-1`.
  required final pulumi.Input<String> destination,

  /// Metric used for the enabled subscription. Valid values: `aggregate-latency`. Default: `aggregate-latency`.
  final pulumi.Input<String?>? metric,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Source Region or Availability Zone that the metric subscription is enabled for. For example, `us-east-1`.
  required final pulumi.Input<String> source,

  /// Statistic used for the enabled subscription. Valid values: `p50`. Default: `p50`.
  final pulumi.Input<String?>? statistic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'metric': ?metric,
      'region': ?region,
      'source': source,
      'statistic': ?statistic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      statistic: pulumi.decodeOptionalInput(
        map['statistic'],
        pulumi.decodeString,
      ),
    );
  }
}
