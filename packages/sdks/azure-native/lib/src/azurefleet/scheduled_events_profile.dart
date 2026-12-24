// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'osimage_notification_profile.dart';
import 'terminate_notification_profile.dart';

/// Specifies Scheduled Event related configurations.
class const ScheduledEventsProfile({
  /// Specifies OS Image Scheduled Event related configurations.
  final pulumi.Input<OSImageNotificationProfile?>? osImageNotificationProfile,

  /// Specifies Terminate Scheduled Event related configurations.
  final pulumi.Input<TerminateNotificationProfile?>?
  terminateNotificationProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osImageNotificationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OSImageNotificationProfile,
            Map<String, dynamic>
          >(osImageNotificationProfile, (value) => value.toMap()),
      'terminateNotificationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            TerminateNotificationProfile,
            Map<String, dynamic>
          >(terminateNotificationProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osImageNotificationProfile: pulumi.decodeOptionalObjectInput(
        map['osImageNotificationProfile'],
        OSImageNotificationProfile.fromMap,
      ),
      terminateNotificationProfile: pulumi.decodeOptionalObjectInput(
        map['terminateNotificationProfile'],
        TerminateNotificationProfile.fromMap,
      ),
    );
  }
}
