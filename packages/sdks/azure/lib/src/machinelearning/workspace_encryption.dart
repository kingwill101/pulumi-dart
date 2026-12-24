// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceEncryption({
  /// The Key Vault URI to access the encryption key.
  required final pulumi.Input<String> keyId,

  /// The ID of the keyVault where the customer owned encryption key is present.
  required final pulumi.Input<String> keyVaultId,

  /// The Key Vault URI to access the encryption key.
  ///
  /// &gt; **Note:** `userAssignedIdentityId` must set when`identity.type` is `UserAssigned` or service won't be able to find the assigned permissions.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'keyVaultId': keyVaultId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
