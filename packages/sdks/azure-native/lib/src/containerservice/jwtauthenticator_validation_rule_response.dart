// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The validation rule for JWTAuthenticator.
class const JWTAuthenticatorValidationRuleResponse({
  /// The CEL expression used to validate the claim or attribute.
  required final pulumi.Input<String> expression,

  /// The validation error message.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': expression, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
