// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitored_subscription.dart';

/// The request to update subscriptions needed to be monitored by the Elastic monitor resource.
class const SubscriptionList({
  /// List of subscriptions and the state of the monitoring.
  final pulumi.Input<List<MonitoredSubscription>?>? monitoredSubscriptionList,

  /// The operation for the patch on the resource.
  final pulumi.Input<dynamic>? operation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoredSubscriptionList':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoredSubscription>,
            List<Map<String, dynamic>>
          >(
            monitoredSubscriptionList,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoredSubscription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operation': ?operation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoredSubscriptionList: pulumi.decodeOptionalInput(
        map['monitoredSubscriptionList'],
        (value) =>
            pulumi.decodeObjectList(value, MonitoredSubscription.fromMap),
      ),
      operation: pulumi.decodeOptionalInput(map['operation'], (value) => value),
    );
  }
}
