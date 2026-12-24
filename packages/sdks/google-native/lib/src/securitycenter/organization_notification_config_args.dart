// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'streaming_config.dart';

/// {@template pulumi_securitycenter_v1_organization_notification_config_args_doc}
/// The set of arguments for OrganizationNotificationConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_organization_notification_config_args_doc}
class const OrganizationNotificationConfigArgs({
  /// Required. Unique identifier provided by the client within the parent scope. It must be between 1 and 128 characters and contain alphanumeric characters, underscores, or hyphens only.
  required final pulumi.Input<String> configId,

  /// The description of the notification config (max of 1024 characters).
  final pulumi.Input<String?>? description,

  /// The relative resource name of this notification config. See: https://cloud.google.com/apis/design/resource_names#relative_resource_name Example: "organizations/{organization_id}/notificationConfigs/notify_public_bucket", "folders/{folder_id}/notificationConfigs/notify_public_bucket", or "projects/{project_id}/notificationConfigs/notify_public_bucket".
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// The Pub/Sub topic to send notifications to. Its format is "projects/[project_id]/topics/[topic]".
  final pulumi.Input<String?>? pubsubTopic,

  /// The config for triggering streaming-based notifications.
  final pulumi.Input<StreamingConfig?>? streamingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'description': ?description,
      'name': ?name,
      'organizationId': organizationId,
      'pubsubTopic': ?pubsubTopic,
      'streamingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamingConfig,
            Map<String, dynamic>
          >(streamingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      pubsubTopic: pulumi.decodeOptionalInput(
        map['pubsubTopic'],
        pulumi.decodeString,
      ),
      streamingConfig: pulumi.decodeOptionalObjectInput(
        map['streamingConfig'],
        StreamingConfig.fromMap,
      ),
    );
  }
}
