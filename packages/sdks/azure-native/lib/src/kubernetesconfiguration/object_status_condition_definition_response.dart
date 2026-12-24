// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status condition of Kubernetes object
class const ObjectStatusConditionDefinitionResponse({
  /// Last time this status condition has changed
  final pulumi.Input<String?>? lastTransitionTime,

  /// A more verbose description of the object status condition
  final pulumi.Input<String?>? message,

  /// Reason for the specified status condition type status
  final pulumi.Input<String?>? reason,

  /// Status of the Kubernetes object condition type
  final pulumi.Input<String?>? status,

  /// Object status condition type for this object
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
