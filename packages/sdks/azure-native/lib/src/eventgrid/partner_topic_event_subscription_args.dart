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

/// {@template pulumi_eventgrid_partner_topic_event_subscription_args_doc}
/// The set of arguments for PartnerTopicEventSubscription.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_topic_event_subscription_args_doc}
class PartnerTopicEventSubscriptionArgs {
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

  /// Name of the partner topic.
  final pulumi.Input<String> partnerTopicName;

  /// The name of the resource group within the user's subscription.
  final pulumi.Input<String> resourceGroupName;

  /// The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  final pulumi.Input<RetryPolicy?>? retryPolicy;

  /// Creates a new [PartnerTopicEventSubscriptionArgs].
  /// [deadLetterDestination] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deadLetterWithResourceIdentity] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deliveryWithResourceIdentity] Information about the destination where events have to be delivered for the event subscription.
  /// [destination] Information about the destination where events have to be delivered for the event subscription.
  /// [eventDeliverySchema] The event delivery schema for the event subscription.
  /// [eventSubscriptionName] Name of the event subscription to be created. Event subscription names must be between 3 and 64 characters in length and use alphanumeric letters only.
  /// [expirationTimeUtc] Expiration time of the event subscription.
  /// [filter] Information about the filter for the event subscription.
  /// [labels] List of user defined labels.
  /// [partnerTopicName] Name of the partner topic.
  /// [resourceGroupName] The name of the resource group within the user's subscription.
  /// [retryPolicy] The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  new({
    this.deadLetterDestination,
    this.deadLetterWithResourceIdentity,
    this.deliveryWithResourceIdentity,
    this.destination,
    pulumi.Input<dynamic>? eventDeliverySchema,
    this.eventSubscriptionName,
    this.expirationTimeUtc,
    this.filter,
    this.labels,
    required this.partnerTopicName,
    required this.resourceGroupName,
    this.retryPolicy,
  }) : eventDeliverySchema =
           eventDeliverySchema ?? pulumi.Input.fromValue('EventGridSchema');

  /// Typed view of [destination].
  pulumi.Output<PartnerTopicEventSubscriptionArgsDestinationUnion?>?
  get destinationValue => switch (destination) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<PartnerTopicEventSubscriptionArgsDestinationUnion?>(
            input,
            (value) => value == null
                ? null
                : PartnerTopicEventSubscriptionArgsDestinationUnion.fromValue(
                    value,
                  ),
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
      'eventDeliverySchema': ?eventDeliverySchema,
      'eventSubscriptionName': ?eventSubscriptionName,
      'expirationTimeUtc': ?expirationTimeUtc,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'labels': ?labels,
      'partnerTopicName': partnerTopicName,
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
      partnerTopicName: pulumi.decodeInput(
        map['partnerTopicName'],
        pulumi.decodeString,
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
sealed class PartnerTopicEventSubscriptionArgsDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PartnerTopicEventSubscriptionArgsDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        item,
      ),
    EventHubEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
        item,
      ),
    HybridConnectionEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        item,
      ),
    MonitorAlertEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        item,
      ),
    NamespaceTopicEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        item,
      ),
    StorageQueueEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
        item,
      ),
    WebHookEventSubscriptionDestination item =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PartnerTopicEventSubscriptionArgsDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PartnerTopicEventSubscriptionArgsDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
        AzureFunctionEventSubscriptionDestination.fromMap(map),
      ),
    'EventHub' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
        EventHubEventSubscriptionDestination.fromMap(map),
      ),
    'HybridConnection' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
        HybridConnectionEventSubscriptionDestination.fromMap(map),
      ),
    'MonitorAlert' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
        MonitorAlertEventSubscriptionDestination.fromMap(map),
      ),
    'NamespaceTopic' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
        NamespaceTopicEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusQueue' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
        ServiceBusQueueEventSubscriptionDestination.fromMap(map),
      ),
    'ServiceBusTopic' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
        ServiceBusTopicEventSubscriptionDestination.fromMap(map),
      ),
    'StorageQueue' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
        StorageQueueEventSubscriptionDestination.fromMap(map),
      ),
    'WebHook' =>
      PartnerTopicEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
        WebHookEventSubscriptionDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PartnerTopicEventSubscriptionArgsDestinationUnion discriminator',
    ),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsAzureFunctionEventSubscriptionDestination(
  final AzureFunctionEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsEventHubEventSubscriptionDestination(
  final EventHubEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsHybridConnectionEventSubscriptionDestination(
  final HybridConnectionEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsMonitorAlertEventSubscriptionDestination(
  final MonitorAlertEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsNamespaceTopicEventSubscriptionDestination(
  final NamespaceTopicEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusQueueEventSubscriptionDestination(
  final ServiceBusQueueEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsServiceBusTopicEventSubscriptionDestination(
  final ServiceBusTopicEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsStorageQueueEventSubscriptionDestination(
  final StorageQueueEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const PartnerTopicEventSubscriptionArgsDestinationUnionAsWebHookEventSubscriptionDestination(
  final WebHookEventSubscriptionDestination value,
) extends PartnerTopicEventSubscriptionArgsDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
