// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Control over how the notification channels in notification_channels are notified when this alert fires, on a per-channel basis.
class const NotificationChannelStrategyResponse({
  /// The full REST resource name for the notification channels that these settings apply to. Each of these correspond to the name field in one of the NotificationChannel objects referenced in the notification_channels field of this AlertPolicy. The format is: projects/[PROJECT_ID_OR_NUMBER]/notificationChannels/[CHANNEL_ID]
  required final pulumi.Input<List<String>> notificationChannelNames,

  /// The frequency at which to send reminder notifications for open incidents.
  required final pulumi.Input<String> renotifyInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationChannelNames': notificationChannelNames,
      'renotifyInterval': renotifyInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationChannelNames: pulumi.decodeInput(
        map['notificationChannelNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      renotifyInterval: pulumi.decodeInput(
        map['renotifyInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
