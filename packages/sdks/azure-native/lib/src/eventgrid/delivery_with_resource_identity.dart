import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination.dart';
import 'event_hub_event_subscription_destination.dart';
import 'event_subscription_identity.dart';
import 'hybrid_connection_event_subscription_destination.dart';
import 'monitor_alert_event_subscription_destination.dart';
import 'namespace_topic_event_subscription_destination.dart';
import 'service_bus_queue_event_subscription_destination.dart';
import 'service_bus_topic_event_subscription_destination.dart';
import 'storage_queue_event_subscription_destination.dart';
import 'web_hook_event_subscription_destination.dart';

/// Information about the delivery for an event subscription with resource identity.
class const DeliveryWithResourceIdentity({
  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery.
  final pulumi.Input<dynamic>? destination,

  /// The identity to use when delivering events.
  final pulumi.Input<EventSubscriptionIdentity?>? identity,
}) {
  /// Typed view of [destination].
  pulumi.Output<DeliveryWithResourceIdentityDestinationUnion?>?
  get destinationValue => switch (destination) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<DeliveryWithResourceIdentityDestinationUnion?>(
        input,
        (value) => value == null
            ? null
            : DeliveryWithResourceIdentityDestinationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionIdentity,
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
        EventSubscriptionIdentity.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class DeliveryWithResourceIdentityDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeliveryWithResourceIdentityDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        item,
      ),
    EventHubEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsEventHubEventSubscriptionDestination(
        item,
      ),
    HybridConnectionEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        item,
      ),
    MonitorAlertEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        item,
      ),
    NamespaceTopicEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        item,
      ),
    StorageQueueEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsStorageQueueEventSubscriptionDestination(
        item,
      ),
    WebHookEventSubscriptionDestination item =>
      DeliveryWithResourceIdentityDestinationUnionAsWebHookEventSubscriptionDestination(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeliveryWithResourceIdentityDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeliveryWithResourceIdentityDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      DeliveryWithResourceIdentityDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        AzureFunctionEventSubscriptionDestination.fromMap(map),
      ),
    'EventHub' =>
      DeliveryWithResourceIdentityDestinationUnionAsEventHubEventSubscriptionDestination(
        EventHubEventSubscriptionDestination.fromMap(map),
      ),
    'HybridConnection' =>
      DeliveryWithResourceIdentityDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        HybridConnectionEventSubscriptionDestination.fromMap(map),
      ),
    'MonitorAlert' =>
      DeliveryWithResourceIdentityDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        MonitorAlertEventSubscriptionDestination.fromMap(map),
      ),
    'NamespaceTopic' =>
      DeliveryWithResourceIdentityDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        NamespaceTopicEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusQueue' =>
      DeliveryWithResourceIdentityDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        ServiceBusQueueEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusTopic' =>
      DeliveryWithResourceIdentityDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        ServiceBusTopicEventSubscriptionDestination.fromMap(map),
      ),
    'StorageQueue' =>
      DeliveryWithResourceIdentityDestinationUnionAsStorageQueueEventSubscriptionDestination(
        StorageQueueEventSubscriptionDestination.fromMap(map),
      ),
    'WebHook' =>
      DeliveryWithResourceIdentityDestinationUnionAsWebHookEventSubscriptionDestination(
        WebHookEventSubscriptionDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeliveryWithResourceIdentityDestinationUnion discriminator',
    ),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsAzureFunctionEventSubscriptionDestination(
  final AzureFunctionEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsEventHubEventSubscriptionDestination(
  final EventHubEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsHybridConnectionEventSubscriptionDestination(
  final HybridConnectionEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsMonitorAlertEventSubscriptionDestination(
  final MonitorAlertEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
  final NamespaceTopicEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
  final ServiceBusQueueEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
  final ServiceBusTopicEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsStorageQueueEventSubscriptionDestination(
  final StorageQueueEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const DeliveryWithResourceIdentityDestinationUnionAsWebHookEventSubscriptionDestination(
  final WebHookEventSubscriptionDestination value,
) extends DeliveryWithResourceIdentityDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
