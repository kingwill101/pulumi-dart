// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_hub_timeouts.dart';

/// {@template pulumi_notifications_notification_hub_notification_hub_args_doc}
/// The set of arguments for NotificationHub.
/// {@endtemplate}
/// {@macro pulumi_notifications_notification_hub_notification_hub_args_doc}
class const NotificationHubArgs({
  /// Notification Hub region.
  required final pulumi.Input<String> notificationHubRegion,
  final pulumi.Input<NotificationHubTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationHubRegion': notificationHubRegion,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationHubTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationHubRegion: pulumi.decodeInput(
        map['notificationHubRegion'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NotificationHubTimeouts.fromMap,
      ),
    );
  }
}
