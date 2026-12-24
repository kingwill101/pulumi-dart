// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault to get the secrets for password.
class const SecretPasswordKeyVaultPropertiesResponse({
  /// The Uri of KeyVault.
  required final pulumi.Input<String> keyVaultUri,

  /// The name of KeyVault password secret.
  required final pulumi.Input<String> secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultUri': keyVaultUri,
      'secretName': secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
    );
  }
}
