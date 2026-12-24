// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyAlertStrategyNotificationChannelStrategy({
  /// The notification channels that these settings apply to. Each of these
  /// correspond to the name field in one of the NotificationChannel objects
  /// referenced in the notificationChannels field of this AlertPolicy. The format is
  /// `projects/[PROJECT_ID_OR_NUMBER]/notificationChannels/[CHANNEL_ID]`
  final pulumi.Input<List<String>?>? notificationChannelNames,

  /// The frequency at which to send reminder notifications for open incidents.
  final pulumi.Input<String?>? renotifyInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationChannelNames': ?notificationChannelNames,
      'renotifyInterval': ?renotifyInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationChannelNames: pulumi.decodeOptionalInput(
        map['notificationChannelNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      renotifyInterval: pulumi.decodeOptionalInput(
        map['renotifyInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
