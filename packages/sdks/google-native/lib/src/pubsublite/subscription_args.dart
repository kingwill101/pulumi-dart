// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_config.dart';
import 'export_config.dart';

/// {@template pulumi_pubsublite_v1_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_pubsublite_v1_subscription_args_doc}
class const SubscriptionArgs({
  /// The settings for this subscription's message delivery.
  final pulumi.Input<DeliveryConfig?>? deliveryConfig,

  /// If present, messages are automatically written from the Pub/Sub Lite topic associated with this subscription to a destination.
  final pulumi.Input<ExportConfig?>? exportConfig,
  final pulumi.Input<String?>? location,

  /// The name of the subscription. Structured like: projects/{project_number}/locations/{location}/subscriptions/{subscription_id}
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// If true, the newly created subscription will only receive messages published after the subscription was created. Otherwise, the entire message backlog will be received on the subscription. Defaults to false.
  final pulumi.Input<bool?>? skipBacklog,

  /// Required. The ID to use for the subscription, which will become the final component of the subscription's name. This value is structured like: `my-sub-name`.
  required final pulumi.Input<String> subscriptionId,

  /// The name of the topic this subscription is attached to. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryConfig,
            Map<String, dynamic>
          >(deliveryConfig, (value) => value.toMap()),
      'exportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExportConfig,
            Map<String, dynamic>
          >(exportConfig, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'skipBacklog': ?skipBacklog,
      'subscriptionId': subscriptionId,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryConfig: pulumi.decodeOptionalObjectInput(
        map['deliveryConfig'],
        DeliveryConfig.fromMap,
      ),
      exportConfig: pulumi.decodeOptionalObjectInput(
        map['exportConfig'],
        ExportConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skipBacklog: pulumi.decodeOptionalInput(
        map['skipBacklog'],
        pulumi.decodeBool,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
