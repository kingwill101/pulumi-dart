// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_configuration.dart';
import 'filters_configuration.dart';

/// {@template pulumi_eventgrid_namespace_topic_event_subscription_args_doc}
/// The set of arguments for NamespaceTopicEventSubscription.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_namespace_topic_event_subscription_args_doc}
class const NamespaceTopicEventSubscriptionArgs({
  /// Information about the delivery configuration of the event subscription.
  final pulumi.Input<DeliveryConfiguration?>? deliveryConfiguration,

  /// The event delivery schema for the event subscription.
  final pulumi.Input<dynamic>? eventDeliverySchema,

  /// Name of the event subscription to be created. Event subscription names must be between 3 and 50 characters in length and use alphanumeric letters only.
  final pulumi.Input<String?>? eventSubscriptionName,

  /// Expiration time of the event subscription.
  final pulumi.Input<String?>? expirationTimeUtc,

  /// Information about the filter for the event subscription.
  final pulumi.Input<FiltersConfiguration?>? filtersConfiguration,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the namespace topic.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryConfiguration,
            Map<String, dynamic>
          >(deliveryConfiguration, (value) => value.toMap()),
      'eventDeliverySchema': ?eventDeliverySchema,
      'eventSubscriptionName': ?eventSubscriptionName,
      'expirationTimeUtc': ?expirationTimeUtc,
      'filtersConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FiltersConfiguration,
            Map<String, dynamic>
          >(filtersConfiguration, (value) => value.toMap()),
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryConfiguration: pulumi.decodeOptionalObjectInput(
        map['deliveryConfiguration'],
        DeliveryConfiguration.fromMap,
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
      filtersConfiguration: pulumi.decodeOptionalObjectInput(
        map['filtersConfiguration'],
        FiltersConfiguration.fromMap,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
