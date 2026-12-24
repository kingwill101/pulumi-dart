// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_notification_endpoint.dart';

/// Managed application notification policy.
class const ApplicationNotificationPolicy({
  /// The managed application notification endpoint.
  required final pulumi.Input<List<ApplicationNotificationEndpoint>>
  notificationEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationEndpoints':
          pulumi.Input.mapInputValue<
            List<ApplicationNotificationEndpoint>,
            List<Map<String, dynamic>>
          >(
            notificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationNotificationEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationEndpoints: pulumi.decodeInput(
        map['notificationEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationNotificationEndpoint.fromMap,
        ),
      ),
    );
  }
}
