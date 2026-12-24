// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_subscription_monitoring_subscription.dart';

/// {@template pulumi_cloudfront_monitoring_subscription_monitoring_subscription_args_doc}
/// The set of arguments for MonitoringSubscription.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_monitoring_subscription_monitoring_subscription_args_doc}
class const MonitoringSubscriptionArgs({
  /// The ID of the distribution that you are enabling metrics for.
  required final pulumi.Input<String> distributionId,

  /// A monitoring subscription. This structure contains information about whether additional CloudWatch metrics are enabled for a given CloudFront distribution.
  required final pulumi.Input<MonitoringSubscriptionMonitoringSubscription>
  monitoringSubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionId': distributionId,
      'monitoringSubscription':
          pulumi.Input.mapInputValue<
            MonitoringSubscriptionMonitoringSubscription,
            Map<String, dynamic>
          >(monitoringSubscription, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionId: pulumi.decodeInput(
        map['distributionId'],
        pulumi.decodeString,
      ),
      monitoringSubscription: pulumi.decodeObjectInput(
        map['monitoringSubscription'],
        MonitoringSubscriptionMonitoringSubscription.fromMap,
      ),
    );
  }
}
