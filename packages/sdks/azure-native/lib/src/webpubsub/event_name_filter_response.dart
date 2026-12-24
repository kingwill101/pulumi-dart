// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter events by their name.
class const EventNameFilterResponse({
  /// Gets or sets a list of system events. Supported events: "connected" and "disconnected". Blocking event "connect" is not supported because it requires a response.
  final pulumi.Input<List<String>?>? systemEvents,

  /// Expected value is 'EventName'.
  required final pulumi.Input<String> type,

  /// Gets or sets a matching pattern for event names.
  /// There are 3 kinds of patterns supported:
  /// 1. "*", it matches any event name
  /// 2. Combine multiple events with ",", for example "event1,event2", it matches events "event1" and "event2"
  /// 3. A single event name, for example, "event1", it matches "event1"
  final pulumi.Input<String?>? userEventPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemEvents': ?systemEvents,
      'type': type,
      'userEventPattern': ?userEventPattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemEvents: pulumi.decodeOptionalInput(
        map['systemEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userEventPattern: pulumi.decodeOptionalInput(
        map['userEventPattern'],
        pulumi.decodeString,
      ),
    );
  }
}
