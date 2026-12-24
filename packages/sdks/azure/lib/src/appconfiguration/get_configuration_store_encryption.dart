// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationStoreEncryption({
  required final pulumi.Input<String> identityClientId,
  required final pulumi.Input<String> keyVaultKeyIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': identityClientId,
      'keyVaultKeyIdentifier': keyVaultKeyIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyVaultKeyIdentifier: pulumi.decodeInput(
        map['keyVaultKeyIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
