// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The claim mapping expression for JWTAuthenticator.
class const JWTAuthenticatorClaimMappingExpressionResponse({
  /// The CEL expression used to access token claims.
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': expression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
