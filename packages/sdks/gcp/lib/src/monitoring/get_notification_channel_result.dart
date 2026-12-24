// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_notification_channel_sensitive_label.dart';

/// Result data returned by getNotificationChannel.
class const GetNotificationChannelResult({
  final String? deletionPolicy,

  /// An optional human-readable description of this notification channel.
  final String? description,
  final String? displayName,

  /// Whether notifications are forwarded to the described channel.
  final bool? enabled,
  final bool? forceDelete,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Configuration fields that define the channel and its behavior.
  final Map<String, String>? labels,

  /// The full REST resource name for this channel. The syntax is:
  /// `projects/[PROJECT_ID]/notificationChannels/[CHANNEL_ID]`.
  final String? name,
  final String? project,
  final List<GetNotificationChannelSensitiveLabel>? sensitiveLabels,
  final String? type,

  /// User-supplied key/value data that does not need to conform to the corresponding NotificationChannelDescriptor's schema, unlike the labels field.
  final Map<String, String>? userLabels,

  /// Indicates whether this channel has been verified or not.
  final String? verificationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'forceDelete': ?forceDelete,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'sensitiveLabels': ?switch (sensitiveLabels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNotificationChannelSensitiveLabel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'userLabels': ?userLabels,
      'verificationStatus': ?verificationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      forceDelete: pulumi.decodeOptional(map['forceDelete'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sensitiveLabels: pulumi.decodeOptional(
        map['sensitiveLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationChannelSensitiveLabel.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userLabels: pulumi.decodeOptional(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      verificationStatus: pulumi.decodeOptional(
        map['verificationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
