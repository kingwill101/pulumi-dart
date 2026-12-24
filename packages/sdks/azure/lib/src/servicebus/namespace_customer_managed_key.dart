// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NamespaceCustomerManagedKey({
  /// The ID of the User Assigned Identity that has access to the key.
  required final pulumi.Input<String> identityId,

  /// Used to specify whether enable Infrastructure Encryption (Double Encryption). Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? infrastructureEncryptionEnabled,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Service Bus Namespace.
  required final pulumi.Input<String> keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityId': identityId,
      'infrastructureEncryptionEnabled': ?infrastructureEncryptionEnabled,
      'keyVaultKeyId': keyVaultKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeInput(map['identityId'], pulumi.decodeString),
      infrastructureEncryptionEnabled: pulumi.decodeOptionalInput(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
