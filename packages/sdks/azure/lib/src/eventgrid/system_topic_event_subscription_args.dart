// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_topic_event_subscription_advanced_filter.dart';
import 'system_topic_event_subscription_azure_function_endpoint.dart';
import 'system_topic_event_subscription_dead_letter_identity.dart';
import 'system_topic_event_subscription_delivery_identity.dart';
import 'system_topic_event_subscription_delivery_property.dart';
import 'system_topic_event_subscription_retry_policy.dart';
import 'system_topic_event_subscription_storage_blob_dead_letter_destination.dart';
import 'system_topic_event_subscription_storage_queue_endpoint.dart';
import 'system_topic_event_subscription_subject_filter.dart';
import 'system_topic_event_subscription_webhook_endpoint.dart';

/// {@template pulumi_eventgrid_system_topic_event_subscription_system_topic_event_subscription_args_doc}
/// The set of arguments for SystemTopicEventSubscription.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_system_topic_event_subscription_system_topic_event_subscription_args_doc}
class const SystemTopicEventSubscriptionArgs({
  /// A `advancedFilter` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionAdvancedFilter?>?
  advancedFilter,

  /// Specifies whether advanced filters should be evaluated against an array of values instead of expecting a singular value. Defaults to `false`.
  final pulumi.Input<bool?>? advancedFilteringOnArraysEnabled,

  /// An `azureFunctionEndpoint` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionAzureFunctionEndpoint?>?
  azureFunctionEndpoint,

  /// A `deadLetterIdentity` block as defined below.
  ///
  /// &gt; **Note:** `storageBlobDeadLetterDestination` must be specified when a `deadLetterIdentity` is specified
  final pulumi.Input<SystemTopicEventSubscriptionDeadLetterIdentity?>?
  deadLetterIdentity,

  /// A `deliveryIdentity` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionDeliveryIdentity?>?
  deliveryIdentity,

  /// One or more `deliveryProperty` blocks as defined below.
  final pulumi.Input<List<SystemTopicEventSubscriptionDeliveryProperty>?>?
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

  /// The name which should be used for this Event Subscription. Changing this forces a new Event Subscription to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the System Topic exists. Changing this forces a new Event Subscription to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `retryPolicy` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionRetryPolicy?>? retryPolicy,

  /// Specifies the id where the Service Bus Queue is located.
  final pulumi.Input<String?>? serviceBusQueueEndpointId,

  /// Specifies the id where the Service Bus Topic is located.
  final pulumi.Input<String?>? serviceBusTopicEndpointId,

  /// A `storageBlobDeadLetterDestination` block as defined below.
  final pulumi.Input<
    SystemTopicEventSubscriptionStorageBlobDeadLetterDestination?
  >?
  storageBlobDeadLetterDestination,

  /// A `storageQueueEndpoint` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionStorageQueueEndpoint?>?
  storageQueueEndpoint,

  /// A `subjectFilter` block as defined below.
  final pulumi.Input<SystemTopicEventSubscriptionSubjectFilter?>? subjectFilter,

  /// The System Topic where the Event Subscription should be created in. Changing this forces a new Event Subscription to be created.
  required final pulumi.Input<String> systemTopic,

  /// A `webhookEndpoint` block as defined below.
  ///
  /// &gt; **Note:** One of `azureFunctionEndpoint`, `eventhubEndpointId`, `hybridConnectionEndpoint`, `hybridConnectionEndpointId`, `serviceBusQueueEndpointId`, `serviceBusTopicEndpointId`, `storageQueueEndpoint` or `webhookEndpoint` must be specified.
  final pulumi.Input<SystemTopicEventSubscriptionWebhookEndpoint?>?
  webhookEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionAdvancedFilter,
            Map<String, dynamic>
          >(advancedFilter, (value) => value.toMap()),
      'advancedFilteringOnArraysEnabled': ?advancedFilteringOnArraysEnabled,
      'azureFunctionEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionAzureFunctionEndpoint,
            Map<String, dynamic>
          >(azureFunctionEndpoint, (value) => value.toMap()),
      'deadLetterIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionDeadLetterIdentity,
            Map<String, dynamic>
          >(deadLetterIdentity, (value) => value.toMap()),
      'deliveryIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionDeliveryIdentity,
            Map<String, dynamic>
          >(deliveryIdentity, (value) => value.toMap()),
      'deliveryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionDeliveryProperty>,
            List<Map<String, dynamic>>
          >(
            deliveryProperties,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionDeliveryProperty,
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
      'resourceGroupName': resourceGroupName,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'serviceBusQueueEndpointId': ?serviceBusQueueEndpointId,
      'serviceBusTopicEndpointId': ?serviceBusTopicEndpointId,
      'storageBlobDeadLetterDestination':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionStorageBlobDeadLetterDestination,
            Map<String, dynamic>
          >(storageBlobDeadLetterDestination, (value) => value.toMap()),
      'storageQueueEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionStorageQueueEndpoint,
            Map<String, dynamic>
          >(storageQueueEndpoint, (value) => value.toMap()),
      'subjectFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionSubjectFilter,
            Map<String, dynamic>
          >(subjectFilter, (value) => value.toMap()),
      'systemTopic': systemTopic,
      'webhookEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            SystemTopicEventSubscriptionWebhookEndpoint,
            Map<String, dynamic>
          >(webhookEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedFilter: pulumi.decodeOptionalObjectInput(
        map['advancedFilter'],
        SystemTopicEventSubscriptionAdvancedFilter.fromMap,
      ),
      advancedFilteringOnArraysEnabled: pulumi.decodeOptionalInput(
        map['advancedFilteringOnArraysEnabled'],
        pulumi.decodeBool,
      ),
      azureFunctionEndpoint: pulumi.decodeOptionalObjectInput(
        map['azureFunctionEndpoint'],
        SystemTopicEventSubscriptionAzureFunctionEndpoint.fromMap,
      ),
      deadLetterIdentity: pulumi.decodeOptionalObjectInput(
        map['deadLetterIdentity'],
        SystemTopicEventSubscriptionDeadLetterIdentity.fromMap,
      ),
      deliveryIdentity: pulumi.decodeOptionalObjectInput(
        map['deliveryIdentity'],
        SystemTopicEventSubscriptionDeliveryIdentity.fromMap,
      ),
      deliveryProperties: pulumi.decodeOptionalInput(
        map['deliveryProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionDeliveryProperty.fromMap,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        SystemTopicEventSubscriptionRetryPolicy.fromMap,
      ),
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
        SystemTopicEventSubscriptionStorageBlobDeadLetterDestination.fromMap,
      ),
      storageQueueEndpoint: pulumi.decodeOptionalObjectInput(
        map['storageQueueEndpoint'],
        SystemTopicEventSubscriptionStorageQueueEndpoint.fromMap,
      ),
      subjectFilter: pulumi.decodeOptionalObjectInput(
        map['subjectFilter'],
        SystemTopicEventSubscriptionSubjectFilter.fromMap,
      ),
      systemTopic: pulumi.decodeInput(map['systemTopic'], pulumi.decodeString),
      webhookEndpoint: pulumi.decodeOptionalObjectInput(
        map['webhookEndpoint'],
        SystemTopicEventSubscriptionWebhookEndpoint.fromMap,
      ),
    );
  }
}
