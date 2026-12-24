// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'new_notifications_response.dart';

/// Result data returned by listPrivateStoreNewPlansNotifications.
class const ListPrivateStoreNewPlansNotificationsResult({
  final List<NewNotificationsResponse>? newPlansNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newPlansNotifications': ?switch (newPlansNotifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NewNotificationsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newPlansNotifications: pulumi.decodeOptional(
        map['newPlansNotifications'],
        (value) =>
            pulumi.decodeObjectList(value, NewNotificationsResponse.fromMap),
      ),
    );
  }
}
