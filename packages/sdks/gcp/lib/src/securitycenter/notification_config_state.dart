// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_config_streaming_config.dart';

/// Input properties used for looking up and filtering NotificationConfig resources.
class const NotificationConfigState({
  /// This must be unique within the organization.
  final pulumi.Input<String?>? configId,

  /// Indicates whether the notifications will be sent for deleted findings.
  final pulumi.Input<bool?>? deletionNotificationsEnabled,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the notification config (max of 1024 characters).
  final pulumi.Input<String?>? description,

  /// The resource name of this notification config, in the format
  /// `organizations/{{organization}}/notificationConfigs/{{config_id}}`.
  final pulumi.Input<String?>? name,

  /// The organization whose Cloud Security Command Center the Notification
  /// Config lives in.
  final pulumi.Input<String?>? organization,

  /// The Pub/Sub topic to send notifications to. Its format is
  /// "projects/[projectId]/topics/[topic]".
  final pulumi.Input<String?>? pubsubTopic,

  /// The service account that needs "pubsub.topics.publish" permission to
  /// publish to the Pub/Sub topic.
  final pulumi.Input<String?>? serviceAccount,

  /// The config for triggering streaming-based notifications.
  /// Structure is documented below.
  final pulumi.Input<NotificationConfigStreamingConfig?>? streamingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': ?configId,
      'deletionNotificationsEnabled': ?deletionNotificationsEnabled,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'name': ?name,
      'organization': ?organization,
      'pubsubTopic': ?pubsubTopic,
      'serviceAccount': ?serviceAccount,
      'streamingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationConfigStreamingConfig,
            Map<String, dynamic>
          >(streamingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      deletionNotificationsEnabled: pulumi.decodeOptionalInput(
        map['deletionNotificationsEnabled'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      pubsubTopic: pulumi.decodeOptionalInput(
        map['pubsubTopic'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      streamingConfig: pulumi.decodeOptionalObjectInput(
        map['streamingConfig'],
        NotificationConfigStreamingConfig.fromMap,
      ),
    );
  }
}
