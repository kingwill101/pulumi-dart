import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination.dart';
import 'dead_letter_with_resource_identity.dart';
import 'delivery_with_resource_identity.dart';
import 'event_hub_event_subscription_destination.dart';
import 'hybrid_connection_event_subscription_destination.dart';
import 'monitor_alert_event_subscription_destination.dart';
import 'namespace_topic_event_subscription_destination.dart';
import 'service_bus_queue_event_subscription_destination.dart';
import 'service_bus_topic_event_subscription_destination.dart';
import 'storage_queue_event_subscription_destination.dart';
import 'web_hook_event_subscription_destination.dart';

/// Properties of the destination info for event subscription supporting push.
class const PushInfo({
  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses the managed identity setup on the parent resource (namely, namespace) to acquire the authentication tokens being used during dead-lettering.
  final pulumi.Input<DeadLetterWithResourceIdentity?>?
  deadLetterDestinationWithResourceIdentity,

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery.
  final pulumi.Input<DeliveryWithResourceIdentity?>?
  deliveryWithResourceIdentity,

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses Azure Event Grid's identity to acquire the authentication tokens being used during delivery.
  final pulumi.Input<dynamic>? destination,

  /// Time span duration in ISO 8601 format that determines how long messages are available to the subscription from the time the message was published.
  /// This duration value is expressed using the following format: \'P(n)Y(n)M(n)DT(n)H(n)M(n)S\', where:
  /// - (n) is replaced by the value of each time element that follows the (n).
  /// - P is the duration (or Period) designator and is always placed at the beginning of the duration.
  /// - Y is the year designator, and it follows the value for the number of years.
  /// - M is the month designator, and it follows the value for the number of months.
  /// - W is the week designator, and it follows the value for the number of weeks.
  /// - D is the day designator, and it follows the value for the number of days.
  /// - T is the time designator, and it precedes the time components.
  /// - H is the hour designator, and it follows the value for the number of hours.
  /// - M is the minute designator, and it follows the value for the number of minutes.
  /// - S is the second designator, and it follows the value for the number of seconds.
  /// This duration value cannot be set greater than the topic’s EventRetentionInDays. It is is an optional field where its minimum value is 1 minute, and its maximum is determined
  /// by topic’s EventRetentionInDays value. The followings are examples of valid values:
  /// - \'P0DT23H12M\' or \'PT23H12M\': for duration of 23 hours and 12 minutes.
  /// - \'P1D\' or \'P1DT0H0M0S\': for duration of 1 day.
  final pulumi.Input<String?>? eventTimeToLive,

  /// The maximum delivery count of the events.
  final pulumi.Input<int?>? maxDeliveryCount,
}) {
  /// Typed view of [destination].
  pulumi.Output<PushInfoDestinationUnion?>? get destinationValue =>
      switch (destination) {
        null => null,
        final input => pulumi.decodeUnionInput<PushInfoDestinationUnion?>(
          input,
          (value) =>
              value == null ? null : PushInfoDestinationUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterDestinationWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeadLetterWithResourceIdentity,
            Map<String, dynamic>
          >(
            deadLetterDestinationWithResourceIdentity,
            (value) => value.toMap(),
          ),
      'deliveryWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryWithResourceIdentity,
            Map<String, dynamic>
          >(deliveryWithResourceIdentity, (value) => value.toMap()),
      'destination': ?destination,
      'eventTimeToLive': ?eventTimeToLive,
      'maxDeliveryCount': ?maxDeliveryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadLetterDestinationWithResourceIdentity: pulumi
          .decodeOptionalObjectInput(
            map['deadLetterDestinationWithResourceIdentity'],
            DeadLetterWithResourceIdentity.fromMap,
          ),
      deliveryWithResourceIdentity: pulumi.decodeOptionalObjectInput(
        map['deliveryWithResourceIdentity'],
        DeliveryWithResourceIdentity.fromMap,
      ),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        (value) => value,
      ),
      eventTimeToLive: pulumi.decodeOptionalInput(
        map['eventTimeToLive'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class PushInfoDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PushInfoDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsAzureFunctionEventSubscriptionDestination(item),
    EventHubEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsEventHubEventSubscriptionDestination(item),
    HybridConnectionEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        item,
      ),
    MonitorAlertEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsMonitorAlertEventSubscriptionDestination(item),
    NamespaceTopicEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        item,
      ),
    StorageQueueEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsStorageQueueEventSubscriptionDestination(item),
    WebHookEventSubscriptionDestination item =>
      PushInfoDestinationUnionAsWebHookEventSubscriptionDestination(item),
    Map map => pulumi.decodeObject(map, PushInfoDestinationUnion.fromMap),
    _ => throw FormatException('Invalid PushInfoDestinationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      PushInfoDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        AzureFunctionEventSubscriptionDestination.fromMap(map),
      ),
    'EventHub' =>
      PushInfoDestinationUnionAsEventHubEventSubscriptionDestination(
        EventHubEventSubscriptionDestination.fromMap(map),
      ),
    'HybridConnection' =>
      PushInfoDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        HybridConnectionEventSubscriptionDestination.fromMap(map),
      ),
    'MonitorAlert' =>
      PushInfoDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        MonitorAlertEventSubscriptionDestination.fromMap(map),
      ),
    'NamespaceTopic' =>
      PushInfoDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        NamespaceTopicEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusQueue' =>
      PushInfoDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        ServiceBusQueueEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusTopic' =>
      PushInfoDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        ServiceBusTopicEventSubscriptionDestination.fromMap(map),
      ),
    'StorageQueue' =>
      PushInfoDestinationUnionAsStorageQueueEventSubscriptionDestination(
        StorageQueueEventSubscriptionDestination.fromMap(map),
      ),
    'WebHook' => PushInfoDestinationUnionAsWebHookEventSubscriptionDestination(
      WebHookEventSubscriptionDestination.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PushInfoDestinationUnion discriminator',
    ),
  };
}

final class const PushInfoDestinationUnionAsAzureFunctionEventSubscriptionDestination(
  final AzureFunctionEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsEventHubEventSubscriptionDestination(
  final EventHubEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsHybridConnectionEventSubscriptionDestination(
  final HybridConnectionEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsMonitorAlertEventSubscriptionDestination(
  final MonitorAlertEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
  final NamespaceTopicEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
  final ServiceBusQueueEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
  final ServiceBusTopicEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsStorageQueueEventSubscriptionDestination(
  final StorageQueueEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const PushInfoDestinationUnionAsWebHookEventSubscriptionDestination(
  final WebHookEventSubscriptionDestination value,
) extends PushInfoDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
