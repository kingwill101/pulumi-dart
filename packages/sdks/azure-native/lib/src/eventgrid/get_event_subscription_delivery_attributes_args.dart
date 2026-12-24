// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_event_subscription_delivery_attributes_args_doc}
/// Arguments for getEventSubscriptionDeliveryAttributes.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_event_subscription_delivery_attributes_args_doc}
class const GetEventSubscriptionDeliveryAttributesArgs({
  /// Name of the event subscription.
  required final pulumi.Input<String> eventSubscriptionName,

  /// The scope of the event subscription. The scope can be a subscription, or a resource group, or a top level resource belonging to a resource provider namespace, or an EventGrid topic. For example, use '/subscriptions/{subscriptionId}/' for a subscription, '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for a resource group, and '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}' for a resource, and '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.EventGrid/topics/{topicName}' for an EventGrid topic.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSubscriptionName': eventSubscriptionName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSubscriptionName: pulumi.decodeInput(
        map['eventSubscriptionName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
