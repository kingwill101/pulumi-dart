// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The credentials for authentication mode UsernamePassword.
class const UsernamePasswordCredentialsResponse({
  /// The name of the secret containing the password.
  required final pulumi.Input<String> passwordSecretName,

  /// The name of the secret containing the username.
  required final pulumi.Input<String> usernameSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordSecretName': passwordSecretName,
      'usernameSecretName': usernameSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordSecretName: pulumi.decodeInput(
        map['passwordSecretName'],
        pulumi.decodeString,
      ),
      usernameSecretName: pulumi.decodeInput(
        map['usernameSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
