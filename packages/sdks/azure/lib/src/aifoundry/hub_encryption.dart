// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubEncryption({
  /// The Key Vault URI to access the encryption key.
  required final pulumi.Input<String> keyId,

  /// The Key Vault ID where the customer owned encryption key exists.
  required final pulumi.Input<String> keyVaultId,

  /// The user assigned identity ID that has access to the encryption key.
  ///
  /// &gt; **Note:** `userAssignedIdentityId` must be set when`identity.type` is `UserAssigned` in order for the service to find the assigned permissions.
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
