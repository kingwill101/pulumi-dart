// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountEncryption({
  /// The full URL path of the Key Vault Key used to encrypt data for this Batch account.
  required final pulumi.Input<String> keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyVaultKeyId': keyVaultKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
