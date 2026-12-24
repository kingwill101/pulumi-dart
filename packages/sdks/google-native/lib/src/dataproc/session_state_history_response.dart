// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Historical state information.
class const SessionStateHistoryResponse({
  /// The state of the session at this point in the session history.
  required final pulumi.Input<String> state,

  /// Details about the state at this point in the session history.
  required final pulumi.Input<String> stateMessage,

  /// The time when the session entered the historical state.
  required final pulumi.Input<String> stateStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': state,
      'stateMessage': stateMessage,
      'stateStartTime': stateStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateStartTime: pulumi.decodeInput(
        map['stateStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
