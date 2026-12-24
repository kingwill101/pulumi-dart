// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_namespace_topic_event_subscription_delivery_attributes_args_doc}
/// Arguments for getNamespaceTopicEventSubscriptionDeliveryAttributes.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_namespace_topic_event_subscription_delivery_attributes_args_doc}
class const GetNamespaceTopicEventSubscriptionDeliveryAttributesArgs({
  /// Name of the event subscription.
  required final pulumi.Input<String> eventSubscriptionName,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the namespace topic.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSubscriptionName': eventSubscriptionName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSubscriptionName: pulumi.decodeInput(
        map['eventSubscriptionName'],
        pulumi.decodeString,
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
