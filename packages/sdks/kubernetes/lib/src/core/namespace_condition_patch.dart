// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NamespaceCondition contains details about state of namespace.
class const NamespaceConditionPatch({
  /// Last time the condition transitioned from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// Human-readable message indicating details about last transition.
  final pulumi.Input<String?>? message,

  /// Unique, one-word, CamelCase reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// Status of the condition, one of True, False, Unknown.
  final pulumi.Input<String?>? status,

  /// Type of namespace controller condition.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'reason': ?reason,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
