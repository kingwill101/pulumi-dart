// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_hub_timeouts.dart';

/// Input properties used for looking up and filtering NotificationHub resources.
class const NotificationHubState({
  /// Notification Hub region.
  final pulumi.Input<String?>? notificationHubRegion,
  final pulumi.Input<NotificationHubTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationHubRegion': ?notificationHubRegion,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationHubTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationHubRegion: pulumi.decodeOptionalInput(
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
