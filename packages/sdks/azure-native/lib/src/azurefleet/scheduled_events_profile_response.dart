// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'osimage_notification_profile_response.dart';
import 'terminate_notification_profile_response.dart';

/// Specifies Scheduled Event related configurations.
class const ScheduledEventsProfileResponse({
  /// Specifies OS Image Scheduled Event related configurations.
  final pulumi.Input<OSImageNotificationProfileResponse?>?
  osImageNotificationProfile,

  /// Specifies Terminate Scheduled Event related configurations.
  final pulumi.Input<TerminateNotificationProfileResponse?>?
  terminateNotificationProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osImageNotificationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OSImageNotificationProfileResponse,
            Map<String, dynamic>
          >(osImageNotificationProfile, (value) => value.toMap()),
      'terminateNotificationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            TerminateNotificationProfileResponse,
            Map<String, dynamic>
          >(terminateNotificationProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osImageNotificationProfile: pulumi.decodeOptionalObjectInput(
        map['osImageNotificationProfile'],
        OSImageNotificationProfileResponse.fromMap,
      ),
      terminateNotificationProfile: pulumi.decodeOptionalObjectInput(
        map['terminateNotificationProfile'],
        TerminateNotificationProfileResponse.fromMap,
      ),
    );
  }
}
