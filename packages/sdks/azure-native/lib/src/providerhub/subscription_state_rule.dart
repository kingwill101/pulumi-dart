// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionStateRule({
  /// The allowed actions.
  final pulumi.Input<List<String>?>? allowedActions,

  /// The subscription state.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedActions': ?allowedActions,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedActions: pulumi.decodeOptionalInput(
        map['allowedActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
