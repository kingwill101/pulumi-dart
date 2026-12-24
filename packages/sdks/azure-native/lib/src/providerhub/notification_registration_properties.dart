// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_endpoint.dart';

class const NotificationRegistrationProperties({
  /// The included events.
  final pulumi.Input<List<String>?>? includedEvents,

  /// The message scope.
  final pulumi.Input<dynamic>? messageScope,

  /// The notification endpoints.
  final pulumi.Input<List<NotificationEndpoint>?>? notificationEndpoints,

  /// The notification mode.
  final pulumi.Input<dynamic>? notificationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedEvents': ?includedEvents,
      'messageScope': ?messageScope,
      'notificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationEndpoint>,
            List<Map<String, dynamic>>
          >(
            notificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationMode': ?notificationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedEvents: pulumi.decodeOptionalInput(
        map['includedEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      messageScope: pulumi.decodeOptionalInput(
        map['messageScope'],
        (value) => value,
      ),
      notificationEndpoints: pulumi.decodeOptionalInput(
        map['notificationEndpoints'],
        (value) => pulumi.decodeObjectList(value, NotificationEndpoint.fromMap),
      ),
      notificationMode: pulumi.decodeOptionalInput(
        map['notificationMode'],
        (value) => value,
      ),
    );
  }
}
