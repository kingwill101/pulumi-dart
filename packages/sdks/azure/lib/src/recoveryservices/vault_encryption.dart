// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VaultEncryption({
  /// Enabling/Disabling the Double Encryption state.
  required final pulumi.Input<bool> infrastructureEncryptionEnabled,

  /// The Key Vault key id used to encrypt this vault. Key managed by Vault Managed Hardware Security Module is also supported.
  required final pulumi.Input<String> keyId,

  /// Indicate that system assigned identity should be used or not. Defaults to `true`. Must be set to `false` when `userAssignedIdentityId` is set.
  ///
  /// &gt; **Note:** `useSystemAssignedIdentity` only be able to set to `false` for **new** vaults. Any vaults containing existing items registered or attempted to be registered to it are not supported. Details can be found in [the document](https://learn.microsoft.com/en-us/azure/backup/encryption-at-rest-with-cmk?tabs=portal#before-you-start)
  ///
  /// &gt; **Note:** Once `infrastructureEncryptionEnabled` has been set it's not possible to change it.
  final pulumi.Input<bool?>? useSystemAssignedIdentity,

  /// Specifies the user assigned identity ID to be used.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureEncryptionEnabled': infrastructureEncryptionEnabled,
      'keyId': keyId,
      'useSystemAssignedIdentity': ?useSystemAssignedIdentity,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureEncryptionEnabled: pulumi.decodeInput(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      useSystemAssignedIdentity: pulumi.decodeOptionalInput(
        map['useSystemAssignedIdentity'],
        pulumi.decodeBool,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
