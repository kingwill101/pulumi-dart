// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An event to be notified for.
class const EventResponse({
  /// The event type for which this notification is enabled (i.e. AutoShutdown, Cost)
  final pulumi.Input<String?>? eventName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventName': ?eventName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventName: pulumi.decodeOptionalInput(
        map['eventName'],
        pulumi.decodeString,
      ),
    );
  }
}
