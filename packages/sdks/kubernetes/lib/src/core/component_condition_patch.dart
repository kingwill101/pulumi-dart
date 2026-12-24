// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the condition of a component.
class const ComponentConditionPatch({
  /// Condition error code for a component. For example, a health check error code.
  final pulumi.Input<String?>? error,

  /// Message about the condition for a component. For example, information about a health check.
  final pulumi.Input<String?>? message,

  /// Status of the condition for a component. Valid values for "Healthy": "True", "False", or "Unknown".
  final pulumi.Input<String?>? status,

  /// Type of condition for a component. Valid value: "Healthy"
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error,
      'message': ?message,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
