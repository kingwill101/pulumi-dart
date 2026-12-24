// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskRegistryCredentialCustom({
  /// The managed identity assigned to this custom credential. For user assigned identity, the value is the client ID of the identity. For system assigned identity, the value is `[system]`.
  final pulumi.Input<String?>? identity,

  /// The login server of the custom Container Registry.
  required final pulumi.Input<String> loginServer,

  /// The password for logging into the custom Container Registry. It can be either a plain text of password, or a Keyvault Secret ID.
  final pulumi.Input<String?>? password,

  /// The username for logging into the custom Container Registry. It can be either a plain text of username, or a Keyvault Secret ID.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'loginServer': loginServer,
      'password': ?password,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      loginServer: pulumi.decodeInput(map['loginServer'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
