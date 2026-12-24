// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryCredentialSetAuthenticationCredentials({
  /// The URI of the secret containing the password in a Key Vault.
  ///
  /// &gt; **Note:** Be aware that you will need to permit the Identity that is created for the Container Registry to have `get` on secrets to the Key Vault, e.g. using the `azure.keyvault.AccessPolicy` resource.
  required final pulumi.Input<String> passwordSecretId,

  /// The URI of the secret containing the username in a Key Vault.
  required final pulumi.Input<String> usernameSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordSecretId': passwordSecretId,
      'usernameSecretId': usernameSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordSecretId: pulumi.decodeInput(
        map['passwordSecretId'],
        pulumi.decodeString,
      ),
      usernameSecretId: pulumi.decodeInput(
        map['usernameSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
