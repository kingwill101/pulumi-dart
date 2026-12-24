// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcNetworkPerformanceMetricSubscription resources.
class const VpcNetworkPerformanceMetricSubscriptionState({
  /// Target Region or Availability Zone that the metric subscription is enabled for. For example, `eu-west-1`.
  final pulumi.Input<String?>? destination,

  /// Metric used for the enabled subscription. Valid values: `aggregate-latency`. Default: `aggregate-latency`.
  final pulumi.Input<String?>? metric,

  /// Data aggregation time for the subscription.
  final pulumi.Input<String?>? period,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Source Region or Availability Zone that the metric subscription is enabled for. For example, `us-east-1`.
  final pulumi.Input<String?>? source,

  /// Statistic used for the enabled subscription. Valid values: `p50`. Default: `p50`.
  final pulumi.Input<String?>? statistic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'metric': ?metric,
      'period': ?period,
      'region': ?region,
      'source': ?source,
      'statistic': ?statistic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      statistic: pulumi.decodeOptionalInput(
        map['statistic'],
        pulumi.decodeString,
      ),
    );
  }
}
