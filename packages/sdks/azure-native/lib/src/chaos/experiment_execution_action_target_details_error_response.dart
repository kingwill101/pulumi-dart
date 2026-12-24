// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model that represents the Experiment action target details error model.
class const ExperimentExecutionActionTargetDetailsErrorResponse({
  /// The error code.
  required final pulumi.Input<String> code,

  /// The error message
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
