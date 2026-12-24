// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountCustomerManagedKey({
  /// The client ID of the managed identity associated with the storage resource.
  required final pulumi.Input<String> identityClientId,

  /// The ID of the Key Vault Key which is used to encrypt the data in this Cognitive Services Account.
  required final pulumi.Input<String> keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': identityClientId,
      'keyVaultKeyId': keyVaultKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
