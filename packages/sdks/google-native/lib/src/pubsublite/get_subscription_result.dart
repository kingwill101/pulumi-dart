// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_config_response.dart';
import 'export_config_response.dart';

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// The settings for this subscription's message delivery.
  final DeliveryConfigResponse? deliveryConfig,

  /// If present, messages are automatically written from the Pub/Sub Lite topic associated with this subscription to a destination.
  final ExportConfigResponse? exportConfig,

  /// The name of the subscription. Structured like: projects/{project_number}/locations/{location}/subscriptions/{subscription_id}
  final String? name,

  /// The name of the topic this subscription is attached to. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}
  final String? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryConfig': ?deliveryConfig?.toMap(),
      'exportConfig': ?exportConfig?.toMap(),
      'name': ?name,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryConfig: pulumi.decodeNullableObject(
        map['deliveryConfig'],
        DeliveryConfigResponse.fromMap,
      ),
      exportConfig: pulumi.decodeNullableObject(
        map['exportConfig'],
        ExportConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      topic: pulumi.decodeOptional(map['topic'], pulumi.decodeString),
    );
  }
}
