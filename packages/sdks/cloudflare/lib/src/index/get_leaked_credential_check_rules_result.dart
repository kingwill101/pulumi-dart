// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLeakedCredentialCheckRulesResult({
  /// Defines the unique ID for this custom detection.
  required final pulumi.Input<String> id,

  /// Defines ehe ruleset expression to use in matching the password in a request.
  required final pulumi.Input<String> password,

  /// Defines the ruleset expression to use in matching the username in a request.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
