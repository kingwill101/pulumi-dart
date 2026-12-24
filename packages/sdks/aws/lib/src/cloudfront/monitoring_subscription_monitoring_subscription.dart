// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_subscription_monitoring_subscription_realtime_metrics_subscription_config.dart';

class const MonitoringSubscriptionMonitoringSubscription({
  /// A subscription configuration for additional CloudWatch metrics. See below.
  required final pulumi.Input<
    MonitoringSubscriptionMonitoringSubscriptionRealtimeMetricsSubscriptionConfig
  >
  realtimeMetricsSubscriptionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'realtimeMetricsSubscriptionConfig':
          pulumi.Input.mapInputValue<
            MonitoringSubscriptionMonitoringSubscriptionRealtimeMetricsSubscriptionConfig,
            Map<String, dynamic>
          >(realtimeMetricsSubscriptionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      realtimeMetricsSubscriptionConfig: pulumi.decodeObjectInput(
        map['realtimeMetricsSubscriptionConfig'],
        MonitoringSubscriptionMonitoringSubscriptionRealtimeMetricsSubscriptionConfig
            .fromMap,
      ),
    );
  }
}
