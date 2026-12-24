// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitored_subscription_response.dart';

/// The request to update subscriptions needed to be monitored by the Datadog monitor resource.
class const SubscriptionListResponse({
  /// List of subscriptions and the state of the monitoring.
  final pulumi.Input<List<MonitoredSubscriptionResponse>?>?
  monitoredSubscriptionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoredSubscriptionList':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoredSubscriptionResponse>,
            List<Map<String, dynamic>>
          >(
            monitoredSubscriptionList,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoredSubscriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoredSubscriptionList: pulumi.decodeOptionalInput(
        map['monitoredSubscriptionList'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitoredSubscriptionResponse.fromMap,
        ),
      ),
    );
  }
}
