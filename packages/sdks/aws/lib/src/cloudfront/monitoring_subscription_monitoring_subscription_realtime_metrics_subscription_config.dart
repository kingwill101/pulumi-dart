// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringSubscriptionMonitoringSubscriptionRealtimeMetricsSubscriptionConfig({
  /// A flag that indicates whether additional CloudWatch metrics are enabled for a given CloudFront distribution. Valid values are `Enabled` and `Disabled`. See below.
  required final pulumi.Input<String> realtimeMetricsSubscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'realtimeMetricsSubscriptionStatus': realtimeMetricsSubscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      realtimeMetricsSubscriptionStatus: pulumi.decodeInput(
        map['realtimeMetricsSubscriptionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
