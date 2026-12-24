import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination_response.dart';
import 'event_hub_event_subscription_destination_response.dart';
import 'event_subscription_identity_response.dart';
import 'hybrid_connection_event_subscription_destination_response.dart';
import 'monitor_alert_event_subscription_destination_response.dart';
import 'namespace_topic_event_subscription_destination_response.dart';
import 'service_bus_queue_event_subscription_destination_response.dart';
import 'service_bus_topic_event_subscription_destination_response.dart';
import 'storage_queue_event_subscription_destination_response.dart';
import 'web_hook_event_subscription_destination_response.dart';

/// Information about the delivery for an event subscription with resource identity.
class const DeliveryWithResourceIdentityResponse({
  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery.
  final pulumi.Input<dynamic>? destination,

  /// The identity to use when delivering events.
  final pulumi.Input<EventSubscriptionIdentityResponse?>? identity,
}) {
  /// Typed view of [destination].
  pulumi.Output<DeliveryWithResourceIdentityResponseDestinationUnion?>?
  get destinationValue => switch (destination) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DeliveryWithResourceIdentityResponseDestinationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DeliveryWithResourceIdentityResponseDestinationUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EventSubscriptionIdentityResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class DeliveryWithResourceIdentityResponseDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryWithResourceIdentityResponseDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        item,
      ),
    EventHubEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        item,
      ),
    HybridConnectionEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        item,
      ),
    MonitorAlertEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        item,
      ),
    NamespaceTopicEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        item,
      ),
    StorageQueueEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        item,
      ),
    WebHookEventSubscriptionDestinationResponse item =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeliveryWithResourceIdentityResponseDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeliveryWithResourceIdentityResponseDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        AzureFunctionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'EventHub' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        EventHubEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'HybridConnection' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        HybridConnectionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'MonitorAlert' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        MonitorAlertEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'NamespaceTopic' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        NamespaceTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusQueue' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        ServiceBusQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusTopic' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        ServiceBusTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'StorageQueue' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        StorageQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'WebHook' =>
      DeliveryWithResourceIdentityResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        WebHookEventSubscriptionDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeliveryWithResourceIdentityResponseDestinationUnion discriminator',
    ),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
  final AzureFunctionEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
  final EventHubEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
  final HybridConnectionEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
  final MonitorAlertEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
  final NamespaceTopicEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
  final ServiceBusQueueEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
  final ServiceBusTopicEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
  final StorageQueueEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityResponseDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
  final WebHookEventSubscriptionDestinationResponse value,
) extends DeliveryWithResourceIdentityResponseDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
