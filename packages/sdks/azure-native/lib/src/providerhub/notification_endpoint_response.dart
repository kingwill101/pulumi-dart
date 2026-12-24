// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotificationEndpointResponse({
  /// The locations.
  final pulumi.Input<List<String>?>? locations,

  /// The notification destination.
  final pulumi.Input<String?>? notificationDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'notificationDestination': ?notificationDestination,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationDestination: pulumi.decodeOptionalInput(
        map['notificationDestination'],
        pulumi.decodeString,
      ),
    );
  }
}
