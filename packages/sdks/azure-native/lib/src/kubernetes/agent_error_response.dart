// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent Errors if any during agent or system component upgrade.
class const AgentErrorResponse({
  /// Agent component where error message occured.
  required final pulumi.Input<String> component,

  /// Agent error message.
  required final pulumi.Input<String> message,

  /// Severity of the error message.
  required final pulumi.Input<String> severity,

  /// The timestamp of error occured (UTC).
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': component,
      'message': message,
      'severity': severity,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeInput(map['component'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
