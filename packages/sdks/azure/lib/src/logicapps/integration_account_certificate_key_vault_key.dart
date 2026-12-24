// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationAccountCertificateKeyVaultKey({
  /// The name of Key Vault Key.
  required final pulumi.Input<String> keyName,

  /// The ID of the Key Vault.
  required final pulumi.Input<String> keyVaultId,

  /// The version of Key Vault Key.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultId': keyVaultId,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
