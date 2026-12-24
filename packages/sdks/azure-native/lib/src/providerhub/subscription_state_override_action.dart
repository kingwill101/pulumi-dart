// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionStateOverrideAction({
  /// The action.
  required final pulumi.Input<dynamic> action,

  /// The state.
  required final pulumi.Input<dynamic> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], (value) => value),
      state: pulumi.decodeInput(map['state'], (value) => value),
    );
  }
}
