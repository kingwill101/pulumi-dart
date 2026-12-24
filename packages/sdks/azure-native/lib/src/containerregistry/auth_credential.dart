// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication credential stored for an upstream.
class const AuthCredential({
  /// The name of the credential.
  final pulumi.Input<dynamic>? name,

  /// KeyVault Secret URI for accessing the password.
  final pulumi.Input<String?>? passwordSecretIdentifier,

  /// KeyVault Secret URI for accessing the username.
  final pulumi.Input<String?>? usernameSecretIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'passwordSecretIdentifier': ?passwordSecretIdentifier,
      'usernameSecretIdentifier': ?usernameSecretIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      passwordSecretIdentifier: pulumi.decodeOptionalInput(
        map['passwordSecretIdentifier'],
        pulumi.decodeString,
      ),
      usernameSecretIdentifier: pulumi.decodeOptionalInput(
        map['usernameSecretIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
