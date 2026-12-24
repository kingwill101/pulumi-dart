// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_subscription_advanced_filter.dart';
import 'event_subscription_azure_function_endpoint.dart';
import 'event_subscription_dead_letter_identity.dart';
import 'event_subscription_delivery_identity.dart';
import 'event_subscription_delivery_property.dart';
import 'event_subscription_retry_policy.dart';
import 'event_subscription_storage_blob_dead_letter_destination.dart';
import 'event_subscription_storage_queue_endpoint.dart';
import 'event_subscription_subject_filter.dart';
import 'event_subscription_webhook_endpoint.dart';

/// {@template pulumi_eventgrid_event_subscription_event_subscription_args_doc}
/// The set of arguments for EventSubscription.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_event_subscription_event_subscription_args_doc}
class const EventSubscriptionArgs({
  /// A `advancedFilter` block as defined below.
  final pulumi.Input<EventSubscriptionAdvancedFilter?>? advancedFilter,

  /// Specifies whether advanced filters should be evaluated against an array of values instead of expecting a singular value. Defaults to `false`.
  final pulumi.Input<bool?>? advancedFilteringOnArraysEnabled,

  /// An `azureFunctionEndpoint` block as defined below.
  final pulumi.Input<EventSubscriptionAzureFunctionEndpoint?>?
  azureFunctionEndpoint,

  /// A `deadLetterIdentity` block as defined below.
  ///
  /// &gt; **Note:** `storageBlobDeadLetterDestination` must be specified when a `deadLetterIdentity` is specified
  final pulumi.Input<EventSubscriptionDeadLetterIdentity?>? deadLetterIdentity,

  /// A `deliveryIdentity` block as defined below.
  final pulumi.Input<EventSubscriptionDeliveryIdentity?>? deliveryIdentity,

  /// One or more `deliveryProperty` blocks as defined below.
  final pulumi.Input<List<EventSubscriptionDeliveryProperty>?>?
  deliveryProperties,

  /// Specifies the event delivery schema for the event subscription. Possible values include: `EventGridSchema`, `CloudEventSchemaV1_0`, `CustomInputSchema`. Defaults to `EventGridSchema`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventDeliverySchema,

  /// Specifies the id where the Event Hub is located.
  final pulumi.Input<String?>? eventhubEndpointId,

  /// Specifies the expiration time of the event subscription (Datetime Format `RFC 3339`).
  final pulumi.Input<String?>? expirationTimeUtc,

  /// Specifies the id where the Hybrid Connection is located.
  final pulumi.Input<String?>? hybridConnectionEndpointId,

  /// A list of applicable event types that need to be part of the event subscription.
  final pulumi.Input<List<String>?>? includedEventTypes,

  /// A list of labels to assign to the event subscription.
  final pulumi.Input<List<String>?>? labels,

  /// Specifies the name of the EventGrid Event Subscription resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `retryPolicy` block as defined below.
  final pulumi.Input<EventSubscriptionRetryPolicy?>? retryPolicy,

  /// Specifies the scope at which the EventGrid Event Subscription should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,

  /// Specifies the id where the Service Bus Queue is located.
  final pulumi.Input<String?>? serviceBusQueueEndpointId,

  /// Specifies the id where the Service Bus Topic is located.
  final pulumi.Input<String?>? serviceBusTopicEndpointId,

  /// A `storageBlobDeadLetterDestination` block as defined below.
  final pulumi.Input<EventSubscriptionStorageBlobDeadLetterDestination?>?
  storageBlobDeadLetterDestination,

  /// A `storageQueueEndpoint` block as defined below.
  final pulumi.Input<EventSubscriptionStorageQueueEndpoint?>?
  storageQueueEndpoint,

  /// A `subjectFilter` block as defined below.
  final pulumi.Input<EventSubscriptionSubjectFilter?>? subjectFilter,

  /// A `webhookEndpoint` block as defined below.
  ///
  /// &gt; **Note:** One of `eventhubEndpointId`, `hybridConnectionEndpointId`, `serviceBusQueueEndpointId`, `serviceBusTopicEndpointId`, `storageQueueEndpoint`, `webhookEndpoint` or `azureFunctionEndpoint` must be specified.
  final pulumi.Input<EventSubscriptionWebhookEndpoint?>? webhookEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedFilter':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionAdvancedFilter,
            Map<String, dynamic>
          >(advancedFilter, (value) => value.toMap()),
      'advancedFilteringOnArraysEnabled': ?advancedFilteringOnArraysEnabled,
      'azureFunctionEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionAzureFunctionEndpoint,
            Map<String, dynamic>
          >(azureFunctionEndpoint, (value) => value.toMap()),
      'deadLetterIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionDeadLetterIdentity,
            Map<String, dynamic>
          >(deadLetterIdentity, (value) => value.toMap()),
      'deliveryIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionDeliveryIdentity,
            Map<String, dynamic>
          >(deliveryIdentity, (value) => value.toMap()),
      'deliveryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventSubscriptionDeliveryProperty>,
            List<Map<String, dynamic>>
          >(
            deliveryProperties,
            (value) =>
                pulumi.Input.encodeList<
                  EventSubscriptionDeliveryProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventDeliverySchema': ?eventDeliverySchema,
      'eventhubEndpointId': ?eventhubEndpointId,
      'expirationTimeUtc': ?expirationTimeUtc,
      'hybridConnectionEndpointId': ?hybridConnectionEndpointId,
      'includedEventTypes': ?includedEventTypes,
      'labels': ?labels,
      'name': ?name,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'scope': scope,
      'serviceBusQueueEndpointId': ?serviceBusQueueEndpointId,
      'serviceBusTopicEndpointId': ?serviceBusTopicEndpointId,
      'storageBlobDeadLetterDestination':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionStorageBlobDeadLetterDestination,
            Map<String, dynamic>
          >(storageBlobDeadLetterDestination, (value) => value.toMap()),
      'storageQueueEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionStorageQueueEndpoint,
            Map<String, dynamic>
          >(storageQueueEndpoint, (value) => value.toMap()),
      'subjectFilter':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionSubjectFilter,
            Map<String, dynamic>
          >(subjectFilter, (value) => value.toMap()),
      'webhookEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionWebhookEndpoint,
            Map<String, dynamic>
          >(webhookEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedFilter: pulumi.decodeOptionalObjectInput(
        map['advancedFilter'],
        EventSubscriptionAdvancedFilter.fromMap,
      ),
      advancedFilteringOnArraysEnabled: pulumi.decodeOptionalInput(
        map['advancedFilteringOnArraysEnabled'],
        pulumi.decodeBool,
      ),
      azureFunctionEndpoint: pulumi.decodeOptionalObjectInput(
        map['azureFunctionEndpoint'],
        EventSubscriptionAzureFunctionEndpoint.fromMap,
      ),
      deadLetterIdentity: pulumi.decodeOptionalObjectInput(
        map['deadLetterIdentity'],
        EventSubscriptionDeadLetterIdentity.fromMap,
      ),
      deliveryIdentity: pulumi.decodeOptionalObjectInput(
        map['deliveryIdentity'],
        EventSubscriptionDeliveryIdentity.fromMap,
      ),
      deliveryProperties: pulumi.decodeOptionalInput(
        map['deliveryProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          EventSubscriptionDeliveryProperty.fromMap,
        ),
      ),
      eventDeliverySchema: pulumi.decodeOptionalInput(
        map['eventDeliverySchema'],
        pulumi.decodeString,
      ),
      eventhubEndpointId: pulumi.decodeOptionalInput(
        map['eventhubEndpointId'],
        pulumi.decodeString,
      ),
      expirationTimeUtc: pulumi.decodeOptionalInput(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      hybridConnectionEndpointId: pulumi.decodeOptionalInput(
        map['hybridConnectionEndpointId'],
        pulumi.decodeString,
      ),
      includedEventTypes: pulumi.decodeOptionalInput(
        map['includedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        EventSubscriptionRetryPolicy.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      serviceBusQueueEndpointId: pulumi.decodeOptionalInput(
        map['serviceBusQueueEndpointId'],
        pulumi.decodeString,
      ),
      serviceBusTopicEndpointId: pulumi.decodeOptionalInput(
        map['serviceBusTopicEndpointId'],
        pulumi.decodeString,
      ),
      storageBlobDeadLetterDestination: pulumi.decodeOptionalObjectInput(
        map['storageBlobDeadLetterDestination'],
        EventSubscriptionStorageBlobDeadLetterDestination.fromMap,
      ),
      storageQueueEndpoint: pulumi.decodeOptionalObjectInput(
        map['storageQueueEndpoint'],
        EventSubscriptionStorageQueueEndpoint.fromMap,
      ),
      subjectFilter: pulumi.decodeOptionalObjectInput(
        map['subjectFilter'],
        EventSubscriptionSubjectFilter.fromMap,
      ),
      webhookEndpoint: pulumi.decodeOptionalObjectInput(
        map['webhookEndpoint'],
        EventSubscriptionWebhookEndpoint.fromMap,
      ),
    );
  }
}
