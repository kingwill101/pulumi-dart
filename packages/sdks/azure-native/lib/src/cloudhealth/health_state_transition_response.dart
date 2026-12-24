// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A health state transition record
class const HealthStateTransitionResponse({
  /// New health state after the transition
  required final pulumi.Input<String> newState,

  /// Timestamp when the transition occurred
  required final pulumi.Input<String> occurredAt,

  /// Previous health state before the transition
  required final pulumi.Input<String> previousState,

  /// Reason of the transition
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newState': newState,
      'occurredAt': occurredAt,
      'previousState': previousState,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newState: pulumi.decodeInput(map['newState'], pulumi.decodeString),
      occurredAt: pulumi.decodeInput(map['occurredAt'], pulumi.decodeString),
      previousState: pulumi.decodeInput(
        map['previousState'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
