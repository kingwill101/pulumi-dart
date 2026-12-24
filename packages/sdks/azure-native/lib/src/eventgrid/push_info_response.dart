import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination_response.dart';
import 'dead_letter_with_resource_identity_response.dart';
import 'delivery_with_resource_identity_response.dart';
import 'event_hub_event_subscription_destination_response.dart';
import 'hybrid_connection_event_subscription_destination_response.dart';
import 'monitor_alert_event_subscription_destination_response.dart';
import 'namespace_topic_event_subscription_destination_response.dart';
import 'service_bus_queue_event_subscription_destination_response.dart';
import 'service_bus_topic_event_subscription_destination_response.dart';
import 'storage_queue_event_subscription_destination_response.dart';
import 'web_hook_event_subscription_destination_response.dart';

/// Properties of the destination info for event subscription supporting push.
class const PushInfoResponse({
  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses the managed identity setup on the parent resource (namely, namespace) to acquire the authentication tokens being used during dead-lettering.
  final pulumi.Input<DeadLetterWithResourceIdentityResponse?>?
  deadLetterDestinationWithResourceIdentity,

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery.
  final pulumi.Input<DeliveryWithResourceIdentityResponse?>?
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
  pulumi.Output<PushInfoResponseDestinationUnion?>? get destinationValue =>
      switch (destination) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<PushInfoResponseDestinationUnion?>(
            input,
            (value) => value == null
                ? null
                : PushInfoResponseDestinationUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterDestinationWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeadLetterWithResourceIdentityResponse,
            Map<String, dynamic>
          >(
            deadLetterDestinationWithResourceIdentity,
            (value) => value.toMap(),
          ),
      'deliveryWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryWithResourceIdentityResponse,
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
            DeadLetterWithResourceIdentityResponse.fromMap,
          ),
      deliveryWithResourceIdentity: pulumi.decodeOptionalObjectInput(
        map['deliveryWithResourceIdentity'],
        DeliveryWithResourceIdentityResponse.fromMap,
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
sealed class PushInfoResponseDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PushInfoResponseDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        item,
      ),
    EventHubEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        item,
      ),
    HybridConnectionEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        item,
      ),
    MonitorAlertEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        item,
      ),
    NamespaceTopicEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        item,
      ),
    StorageQueueEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        item,
      ),
    WebHookEventSubscriptionDestinationResponse item =>
      PushInfoResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PushInfoResponseDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PushInfoResponseDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      PushInfoResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        AzureFunctionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'EventHub' =>
      PushInfoResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        EventHubEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'HybridConnection' =>
      PushInfoResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        HybridConnectionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'MonitorAlert' =>
      PushInfoResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        MonitorAlertEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'NamespaceTopic' =>
      PushInfoResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        NamespaceTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusQueue' =>
      PushInfoResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        ServiceBusQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusTopic' =>
      PushInfoResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        ServiceBusTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'StorageQueue' =>
      PushInfoResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        StorageQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'WebHook' =>
      PushInfoResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        WebHookEventSubscriptionDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PushInfoResponseDestinationUnion discriminator',
    ),
  };
}

final class const PushInfoResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
  final AzureFunctionEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
  final EventHubEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
  final HybridConnectionEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
  final MonitorAlertEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
  final NamespaceTopicEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
  final ServiceBusQueueEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
  final ServiceBusTopicEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
  final StorageQueueEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const PushInfoResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
  final WebHookEventSubscriptionDestinationResponse value,
) extends PushInfoResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
