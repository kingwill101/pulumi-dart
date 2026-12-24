// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionRetryPolicy({
  /// Specifies the time to live (in minutes) for events. Supported range is `1` to `1440`. See [official documentation](https://docs.microsoft.com/azure/event-grid/manage-event-delivery#set-retry-policy) for more details.
  required final pulumi.Input<int> eventTimeToLive,

  /// Specifies the maximum number of delivery retry attempts for events.
  required final pulumi.Input<int> maxDeliveryAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTimeToLive': eventTimeToLive,
      'maxDeliveryAttempts': maxDeliveryAttempts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTimeToLive: pulumi.decodeInput(
        map['eventTimeToLive'],
        pulumi.decodeInt,
      ),
      maxDeliveryAttempts: pulumi.decodeInput(
        map['maxDeliveryAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
