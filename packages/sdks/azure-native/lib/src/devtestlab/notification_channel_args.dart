// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event.dart';

/// {@template pulumi_devtestlab_notification_channel_args_doc}
/// The set of arguments for NotificationChannel.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_notification_channel_args_doc}
class const NotificationChannelArgs({
  /// Description of notification.
  final pulumi.Input<String?>? description,

  /// The email recipient to send notifications to (can be a list of semi-colon separated email addresses).
  final pulumi.Input<String?>? emailRecipient,

  /// The list of event for which this notification is enabled.
  final pulumi.Input<List<Event>?>? events,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the notification channel.
  final pulumi.Input<String?>? name,

  /// The locale to use when sending a notification (fallback for unsupported languages is EN).
  final pulumi.Input<String?>? notificationLocale,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The webhook URL to send notifications to.
  final pulumi.Input<String?>? webHookUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'emailRecipient': ?emailRecipient,
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<Event>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) => pulumi.Input.encodeList<Event, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'notificationLocale': ?notificationLocale,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'webHookUrl': ?webHookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      emailRecipient: pulumi.decodeOptionalInput(
        map['emailRecipient'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, Event.fromMap),
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationLocale: pulumi.decodeOptionalInput(
        map['notificationLocale'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webHookUrl: pulumi.decodeOptionalInput(
        map['webHookUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
