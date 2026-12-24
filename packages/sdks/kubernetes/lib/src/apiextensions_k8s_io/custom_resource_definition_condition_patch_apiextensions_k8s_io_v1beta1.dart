// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CustomResourceDefinitionCondition contains details for the current condition of this pod.
class const CustomResourceDefinitionConditionPatchApiextensionsK8sIoV1beta1({
  /// lastTransitionTime last time the condition transitioned from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// message is a human-readable message indicating details about last transition.
  final pulumi.Input<String?>? message,

  /// reason is a unique, one-word, CamelCase reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// status is the status of the condition. Can be True, False, Unknown.
  final pulumi.Input<String?>? status,

  /// type is the type of the condition. Types include Established, NamesAccepted and Terminating.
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
