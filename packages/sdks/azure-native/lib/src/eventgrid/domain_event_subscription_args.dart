import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination.dart';
import 'dead_letter_with_resource_identity.dart';
import 'delivery_with_resource_identity.dart';
import 'event_hub_event_subscription_destination.dart';
import 'event_subscription_filter.dart';
import 'hybrid_connection_event_subscription_destination.dart';
import 'monitor_alert_event_subscription_destination.dart';
import 'namespace_topic_event_subscription_destination.dart';
import 'retry_policy.dart';
import 'service_bus_queue_event_subscription_destination.dart';
import 'service_bus_topic_event_subscription_destination.dart';
import 'storage_blob_dead_letter_destination.dart';
import 'storage_queue_event_subscription_destination.dart';
import 'web_hook_event_subscription_destination.dart';

/// {@template pulumi_eventgrid_domain_event_subscription_args_doc}
/// The set of arguments for DomainEventSubscription.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_domain_event_subscription_args_doc}
class DomainEventSubscriptionArgs {
  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses Azure Event Grid's identity to acquire the authentication tokens being used during delivery / dead-lettering.
  final pulumi.Input<StorageBlobDeadLetterDestination?>? deadLetterDestination;

  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery / dead-lettering.
  final pulumi.Input<DeadLetterWithResourceIdentity?>?
  deadLetterWithResourceIdentity;

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery / dead-lettering.
  final pulumi.Input<DeliveryWithResourceIdentity?>?
  deliveryWithResourceIdentity;

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses Azure Event Grid's identity to acquire the authentication tokens being used during delivery / dead-lettering.
  final pulumi.Input<dynamic>? destination;

  /// Name of the domain topic.
  final pulumi.Input<String> domainName;

  /// The event delivery schema for the event subscription.
  final pulumi.Input<dynamic>? eventDeliverySchema;

  /// Name of the event subscription to be created. Event subscription names must be between 3 and 64 characters in length and use alphanumeric letters only.
  final pulumi.Input<String?>? eventSubscriptionName;

  /// Expiration time of the event subscription.
  final pulumi.Input<String?>? expirationTimeUtc;

  /// Information about the filter for the event subscription.
  final pulumi.Input<EventSubscriptionFilter?>? filter;

  /// List of user defined labels.
  final pulumi.Input<List<String>?>? labels;

  /// The name of the resource group within the user's subscription.
  final pulumi.Input<String> resourceGroupName;

  /// The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  final pulumi.Input<RetryPolicy?>? retryPolicy;

  /// Creates a new [DomainEventSubscriptionArgs].
  /// [deadLetterDestination] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deadLetterWithResourceIdentity] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deliveryWithResourceIdentity] Information about the destination where events have to be delivered for the event subscription.
  /// [destination] Information about the destination where events have to be delivered for the event subscription.
  /// [domainName] Name of the domain topic.
  /// [eventDeliverySchema] The event delivery schema for the event subscription.
  /// [eventSubscriptionName] Name of the event subscription to be created. Event subscription names must be between 3 and 64 characters in length and use alphanumeric letters only.
  /// [expirationTimeUtc] Expiration time of the event subscription.
  /// [filter] Information about the filter for the event subscription.
  /// [labels] List of user defined labels.
  /// [resourceGroupName] The name of the resource group within the user's subscription.
  /// [retryPolicy] The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  new({
    this.deadLetterDestination,
    this.deadLetterWithResourceIdentity,
    this.deliveryWithResourceIdentity,
    this.destination,
    required this.domainName,
    pulumi.Input<dynamic>? eventDeliverySchema,
    this.eventSubscriptionName,
    this.expirationTimeUtc,
    this.filter,
    this.labels,
    required this.resourceGroupName,
    this.retryPolicy,
  }) : eventDeliverySchema =
           eventDeliverySchema ?? pulumi.Input.fromValue('EventGridSchema');

  /// Typed view of [destination].
  pulumi.Output<DomainEventSubscriptionArgsDestinationUnion?>?
  get destinationValue => switch (destination) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<DomainEventSubscriptionArgsDestinationUnion?>(
        input,
        (value) => value == null
            ? null
            : DomainEventSubscriptionArgsDestinationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterDestination':
          ?pulumi.Input.mapOptionalInputValue<
            StorageBlobDeadLetterDestination,
            Map<String, dynamic>
          >(deadLetterDestination, (value) => value.toMap()),
      'deadLetterWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeadLetterWithResourceIdentity,
            Map<String, dynamic>
          >(deadLetterWithResourceIdentity, (value) => value.toMap()),
      'deliveryWithResourceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryWithResourceIdentity,
            Map<String, dynamic>
          >(deliveryWithResourceIdentity, (value) => value.toMap()),
      'destination': ?destination,
      'domainName': domainName,
      'eventDeliverySchema': ?eventDeliverySchema,
      'eventSubscriptionName': ?eventSubscriptionName,
      'expirationTimeUtc': ?expirationTimeUtc,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'labels': ?labels,
      'resourceGroupName': resourceGroupName,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadLetterDestination: pulumi.decodeOptionalObjectInput(
        map['deadLetterDestination'],
        StorageBlobDeadLetterDestination.fromMap,
      ),
      deadLetterWithResourceIdentity: pulumi.decodeOptionalObjectInput(
        map['deadLetterWithResourceIdentity'],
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
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      eventDeliverySchema: pulumi.decodeOptionalInput(
        map['eventDeliverySchema'],
        (value) => value,
      ),
      eventSubscriptionName: pulumi.decodeOptionalInput(
        map['eventSubscriptionName'],
        pulumi.decodeString,
      ),
      expirationTimeUtc: pulumi.decodeOptionalInput(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        EventSubscriptionFilter.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicy.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class DomainEventSubscriptionArgsDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DomainEventSubscriptionArgsDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        item,
      ),
    EventHubEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
        item,
      ),
    HybridConnectionEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        item,
      ),
    MonitorAlertEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        item,
      ),
    NamespaceTopicEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        item,
      ),
    StorageQueueEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
        item,
      ),
    WebHookEventSubscriptionDestination item =>
      DomainEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DomainEventSubscriptionArgsDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DomainEventSubscriptionArgsDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      DomainEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        AzureFunctionEventSubscriptionDestination.fromMap(map),
      ),
    'EventHub' =>
      DomainEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
        EventHubEventSubscriptionDestination.fromMap(map),
      ),
    'HybridConnection' =>
      DomainEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        HybridConnectionEventSubscriptionDestination.fromMap(map),
      ),
    'MonitorAlert' =>
      DomainEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        MonitorAlertEventSubscriptionDestination.fromMap(map),
      ),
    'NamespaceTopic' =>
      DomainEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        NamespaceTopicEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusQueue' =>
      DomainEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        ServiceBusQueueEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusTopic' =>
      DomainEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        ServiceBusTopicEventSubscriptionDestination.fromMap(map),
      ),
    'StorageQueue' =>
      DomainEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
        StorageQueueEventSubscriptionDestination.fromMap(map),
      ),
    'WebHook' =>
      DomainEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
        WebHookEventSubscriptionDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DomainEventSubscriptionArgsDestinationUnion discriminator',
    ),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
  final AzureFunctionEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
  final EventHubEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
  final HybridConnectionEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
  final MonitorAlertEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
  final NamespaceTopicEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
  final ServiceBusQueueEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
  final ServiceBusTopicEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
  final StorageQueueEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const DomainEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
  final WebHookEventSubscriptionDestination value,
) extends DomainEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
