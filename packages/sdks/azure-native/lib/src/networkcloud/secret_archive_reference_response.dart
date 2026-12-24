// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretArchiveReferenceResponse({
  /// The resource ID of the key vault containing the secret.
  required final pulumi.Input<String> keyVaultId,

  /// The name of the secret in the key vault.
  required final pulumi.Input<String> secretName,

  /// The version of the secret in the key vault.
  required final pulumi.Input<String> secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': keyVaultId,
      'secretName': secretName,
      'secretVersion': secretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
