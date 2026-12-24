// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_health_response.dart';

/// Authentication credential stored for an upstream.
class const AuthCredentialResponse({
  /// This provides data pertaining to the health of the auth credential.
  required final pulumi.Input<CredentialHealthResponse> credentialHealth,

  /// The name of the credential.
  final pulumi.Input<String?>? name,

  /// KeyVault Secret URI for accessing the password.
  final pulumi.Input<String?>? passwordSecretIdentifier,

  /// KeyVault Secret URI for accessing the username.
  final pulumi.Input<String?>? usernameSecretIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialHealth':
          pulumi.Input.mapInputValue<
            CredentialHealthResponse,
            Map<String, dynamic>
          >(credentialHealth, (value) => value.toMap()),
      'name': ?name,
      'passwordSecretIdentifier': ?passwordSecretIdentifier,
      'usernameSecretIdentifier': ?usernameSecretIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialHealth: pulumi.decodeObjectInput(
        map['credentialHealth'],
        CredentialHealthResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
