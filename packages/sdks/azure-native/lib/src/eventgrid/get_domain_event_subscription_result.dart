import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_function_event_subscription_destination_response.dart';
import 'dead_letter_with_resource_identity_response.dart';
import 'delivery_with_resource_identity_response.dart';
import 'event_hub_event_subscription_destination_response.dart';
import 'event_subscription_filter_response.dart';
import 'hybrid_connection_event_subscription_destination_response.dart';
import 'monitor_alert_event_subscription_destination_response.dart';
import 'namespace_topic_event_subscription_destination_response.dart';
import 'retry_policy_response.dart';
import 'service_bus_queue_event_subscription_destination_response.dart';
import 'service_bus_topic_event_subscription_destination_response.dart';
import 'storage_blob_dead_letter_destination_response.dart';
import 'storage_queue_event_subscription_destination_response.dart';
import 'system_data_response.dart';
import 'web_hook_event_subscription_destination_response.dart';

/// Result data returned by getDomainEventSubscription.
class GetDomainEventSubscriptionResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses Azure Event Grid's identity to acquire the authentication tokens being used during delivery / dead-lettering.
  final StorageBlobDeadLetterDestinationResponse? deadLetterDestination;

  /// The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery / dead-lettering.
  final DeadLetterWithResourceIdentityResponse? deadLetterWithResourceIdentity;

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery / dead-lettering.
  final DeliveryWithResourceIdentityResponse? deliveryWithResourceIdentity;

  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses Azure Event Grid's identity to acquire the authentication tokens being used during delivery / dead-lettering.
  final dynamic destination;

  /// The event delivery schema for the event subscription.
  final String? eventDeliverySchema;

  /// Expiration time of the event subscription.
  final String? expirationTimeUtc;

  /// Information about the filter for the event subscription.
  final EventSubscriptionFilterResponse? filter;

  /// Fully qualified identifier of the resource.
  final String? id;

  /// List of user defined labels.
  final List<String>? labels;

  /// Name of the resource.
  final String? name;

  /// Provisioning state of the event subscription.
  final String? provisioningState;

  /// The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  final RetryPolicyResponse? retryPolicy;

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData;

  /// Name of the topic of the event subscription.
  final String? topic;

  /// Type of the resource.
  final String? type;

  /// Creates a new [GetDomainEventSubscriptionResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [deadLetterDestination] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deadLetterWithResourceIdentity] The dead letter destination of the event subscription. Any event that cannot be delivered to its' destination is sent to the dead letter destination.
  /// [deliveryWithResourceIdentity] Information about the destination where events have to be delivered for the event subscription.
  /// [destination] Information about the destination where events have to be delivered for the event subscription.
  /// [eventDeliverySchema] The event delivery schema for the event subscription.
  /// [expirationTimeUtc] Expiration time of the event subscription.
  /// [filter] Information about the filter for the event subscription.
  /// [id] Fully qualified identifier of the resource.
  /// [labels] List of user defined labels.
  /// [name] Name of the resource.
  /// [provisioningState] Provisioning state of the event subscription.
  /// [retryPolicy] The retry policy for events. This can be used to configure maximum number of delivery attempts and time to live for events.
  /// [systemData] The system metadata relating to the Event Grid resource.
  /// [topic] Name of the topic of the event subscription.
  /// [type] Type of the resource.
  new({
    this.azureApiVersion,
    this.deadLetterDestination,
    this.deadLetterWithResourceIdentity,
    this.deliveryWithResourceIdentity,
    this.destination,
    String? eventDeliverySchema,
    this.expirationTimeUtc,
    this.filter,
    this.id,
    this.labels,
    this.name,
    this.provisioningState,
    this.retryPolicy,
    this.systemData,
    this.topic,
    this.type,
  }) : eventDeliverySchema = eventDeliverySchema ?? 'EventGridSchema';

  /// Typed view of [destination].
  GetDomainEventSubscriptionResultDestinationUnion? get destinationValue =>
      pulumi.decodeOptional(
        destination,
        GetDomainEventSubscriptionResultDestinationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deadLetterDestination': ?deadLetterDestination?.toMap(),
      'deadLetterWithResourceIdentity': ?deadLetterWithResourceIdentity
          ?.toMap(),
      'deliveryWithResourceIdentity': ?deliveryWithResourceIdentity?.toMap(),
      'destination': ?destination,
      'eventDeliverySchema': ?eventDeliverySchema,
      'expirationTimeUtc': ?expirationTimeUtc,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'retryPolicy': ?retryPolicy?.toMap(),
      'systemData': ?systemData?.toMap(),
      'topic': ?topic,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deadLetterDestination: pulumi.decodeNullableObject(
        map['deadLetterDestination'],
        StorageBlobDeadLetterDestinationResponse.fromMap,
      ),
      deadLetterWithResourceIdentity: pulumi.decodeNullableObject(
        map['deadLetterWithResourceIdentity'],
        DeadLetterWithResourceIdentityResponse.fromMap,
      ),
      deliveryWithResourceIdentity: pulumi.decodeNullableObject(
        map['deliveryWithResourceIdentity'],
        DeliveryWithResourceIdentityResponse.fromMap,
      ),
      destination: pulumi.decodeOptional(map['destination'], (value) => value),
      eventDeliverySchema: pulumi.decodeOptional(
        map['eventDeliverySchema'],
        pulumi.decodeString,
      ),
      expirationTimeUtc: pulumi.decodeOptional(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        EventSubscriptionFilterResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retryPolicy: pulumi.decodeNullableObject(
        map['retryPolicy'],
        RetryPolicyResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      topic: pulumi.decodeOptional(map['topic'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class GetDomainEventSubscriptionResultDestinationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDomainEventSubscriptionResultDestinationUnion item => item,
    AzureFunctionEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        item,
      ),
    EventHubEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        item,
      ),
    HybridConnectionEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        item,
      ),
    MonitorAlertEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        item,
      ),
    NamespaceTopicEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusQueueEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        item,
      ),
    ServiceBusTopicEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        item,
      ),
    StorageQueueEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        item,
      ),
    WebHookEventSubscriptionDestinationResponse item =>
      GetDomainEventSubscriptionResultDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetDomainEventSubscriptionResultDestinationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDomainEventSubscriptionResultDestinationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureFunction' =>
      GetDomainEventSubscriptionResultDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
        AzureFunctionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'EventHub' =>
      GetDomainEventSubscriptionResultDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
        EventHubEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'HybridConnection' =>
      GetDomainEventSubscriptionResultDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
        HybridConnectionEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'MonitorAlert' =>
      GetDomainEventSubscriptionResultDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
        MonitorAlertEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'NamespaceTopic' =>
      GetDomainEventSubscriptionResultDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
        NamespaceTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusQueue' =>
      GetDomainEventSubscriptionResultDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
        ServiceBusQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'ServiceBusTopic' =>
      GetDomainEventSubscriptionResultDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
        ServiceBusTopicEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'StorageQueue' =>
      GetDomainEventSubscriptionResultDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
        StorageQueueEventSubscriptionDestinationResponse.fromMap(map),
      ),
    'WebHook' =>
      GetDomainEventSubscriptionResultDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
        WebHookEventSubscriptionDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDomainEventSubscriptionResultDestinationUnion discriminator',
    ),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsAzureFunctionEventSubscriptionDestinationResponse(
  final AzureFunctionEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureFunction',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsEventHubEventSubscriptionDestinationResponse(
  final EventHubEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsHybridConnectionEventSubscriptionDestinationResponse(
  final HybridConnectionEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'HybridConnection',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsMonitorAlertEventSubscriptionDestinationResponse(
  final MonitorAlertEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'MonitorAlert',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsNamespaceTopicEventSubscriptionDestinationResponse(
  final NamespaceTopicEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NamespaceTopic',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsServiceBusQueueEventSubscriptionDestinationResponse(
  final ServiceBusQueueEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusQueue',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsServiceBusTopicEventSubscriptionDestinationResponse(
  final ServiceBusTopicEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBusTopic',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsStorageQueueEventSubscriptionDestinationResponse(
  final StorageQueueEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'StorageQueue',
    ...value.toMap(),
  };
}

final class const GetDomainEventSubscriptionResultDestinationUnionAsWebHookEventSubscriptionDestinationResponse(
  final WebHookEventSubscriptionDestinationResponse value,
) extends GetDomainEventSubscriptionResultDestinationUnion {
  @override
  Map<String, dynamic> toMap() => {'endpointType': 'WebHook', ...value.toMap()};
}
