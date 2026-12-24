// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_domain_topic_event_subscription_full_url_args_doc}
/// Arguments for getDomainTopicEventSubscriptionFullUrl.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_domain_topic_event_subscription_full_url_args_doc}
class const GetDomainTopicEventSubscriptionFullUrlArgs({
  /// Name of the top level domain.
  required final pulumi.Input<String> domainName,

  /// Name of the event subscription.
  required final pulumi.Input<String> eventSubscriptionName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the domain topic.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'eventSubscriptionName': eventSubscriptionName,
      'resourceGroupName': resourceGroupName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      eventSubscriptionName: pulumi.decodeInput(
        map['eventSubscriptionName'],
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
