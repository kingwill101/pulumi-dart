// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The extra claim mapping expression for JWTAuthenticator.
class const JWTAuthenticatorExtraClaimMappingExpressionResponse({
  /// The key of the extra attribute.
  required final pulumi.Input<String> key,

  /// The CEL expression used to extract the value of the extra attribute.
  required final pulumi.Input<String> valueExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'valueExpression': valueExpression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      valueExpression: pulumi.decodeInput(
        map['valueExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
