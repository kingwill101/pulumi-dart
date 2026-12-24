// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'streaming_config_response.dart';

/// Result data returned by getOrganizationNotificationConfig.
class const GetOrganizationNotificationConfigResult({
  /// The description of the notification config (max of 1024 characters).
  final String? description,

  /// The relative resource name of this notification config. See: https://cloud.google.com/apis/design/resource_names#relative_resource_name Example: "organizations/{organization_id}/notificationConfigs/notify_public_bucket", "folders/{folder_id}/notificationConfigs/notify_public_bucket", or "projects/{project_id}/notificationConfigs/notify_public_bucket".
  final String? name,

  /// The Pub/Sub topic to send notifications to. Its format is "projects/[project_id]/topics/[topic]".
  final String? pubsubTopic,

  /// The service account that needs "pubsub.topics.publish" permission to publish to the Pub/Sub topic.
  final String? serviceAccount,

  /// The config for triggering streaming-based notifications.
  final StreamingConfigResponse? streamingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'pubsubTopic': ?pubsubTopic,
      'serviceAccount': ?serviceAccount,
      'streamingConfig': ?streamingConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pubsubTopic: pulumi.decodeOptional(
        map['pubsubTopic'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      streamingConfig: pulumi.decodeNullableObject(
        map['streamingConfig'],
        StreamingConfigResponse.fromMap,
      ),
    );
  }
}
