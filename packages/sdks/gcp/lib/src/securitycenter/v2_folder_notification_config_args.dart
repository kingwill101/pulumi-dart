// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_folder_notification_config_streaming_config.dart';

/// {@template pulumi_securitycenter_v2_folder_notification_config_v2_folder_notification_config_args_doc}
/// The set of arguments for V2FolderNotificationConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v2_folder_notification_config_v2_folder_notification_config_args_doc}
class const V2FolderNotificationConfigArgs({
  /// This must be unique within the organization.
  required final pulumi.Input<String> configId,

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

  /// Numerical ID of the parent folder.
  required final pulumi.Input<String> folder,

  /// Location ID of the parent organization. If not provided, 'global' will be used as the default location.
  final pulumi.Input<String?>? location,

  /// The Pub/Sub topic to send notifications to. Its format is
  /// "projects/[projectId]/topics/[topic]".
  required final pulumi.Input<String> pubsubTopic,

  /// The config for triggering streaming-based notifications.
  /// Structure is documented below.
  required final pulumi.Input<V2FolderNotificationConfigStreamingConfig>
  streamingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'deletionNotificationsEnabled': ?deletionNotificationsEnabled,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'folder': folder,
      'location': ?location,
      'pubsubTopic': pubsubTopic,
      'streamingConfig':
          pulumi.Input.mapInputValue<
            V2FolderNotificationConfigStreamingConfig,
            Map<String, dynamic>
          >(streamingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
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
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pubsubTopic: pulumi.decodeInput(map['pubsubTopic'], pulumi.decodeString),
      streamingConfig: pulumi.decodeObjectInput(
        map['streamingConfig'],
        V2FolderNotificationConfigStreamingConfig.fromMap,
      ),
    );
  }
}
