// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message encapsulating a series of Session states and the time that the DeviceSession first entered those states.
class const SessionStateEventResponse({
  /// The time that the session_state first encountered that state.
  required final pulumi.Input<String> eventTime,

  /// The session_state tracked by this event
  required final pulumi.Input<String> sessionState,

  /// A human-readable message to explain the state.
  required final pulumi.Input<String> stateMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTime': eventTime,
      'sessionState': sessionState,
      'stateMessage': stateMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTime: pulumi.decodeInput(map['eventTime'], pulumi.decodeString),
      sessionState: pulumi.decodeInput(
        map['sessionState'],
        pulumi.decodeString,
      ),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
