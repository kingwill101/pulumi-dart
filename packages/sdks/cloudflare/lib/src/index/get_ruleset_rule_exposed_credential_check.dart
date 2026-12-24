// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleExposedCredentialCheck({
  /// An expression that selects the password used in the credentials check.
  required final pulumi.Input<String> passwordExpression,

  /// An expression that selects the user ID used in the credentials check.
  required final pulumi.Input<String> usernameExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordExpression': passwordExpression,
      'usernameExpression': usernameExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordExpression: pulumi.decodeInput(
        map['passwordExpression'],
        pulumi.decodeString,
      ),
      usernameExpression: pulumi.decodeInput(
        map['usernameExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
