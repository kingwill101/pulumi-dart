// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The CMK encryption settings on the Device Update account.
class const EncryptionResponse({
  /// The URI of the key vault
  final pulumi.Input<String?>? keyVaultKeyUri,

  /// The full resourceId of the user assigned identity to be used for key vault access. Identity has to be also assigned to the Account
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyUri': ?keyVaultKeyUri,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyUri: pulumi.decodeOptionalInput(
        map['keyVaultKeyUri'],
        pulumi.decodeString,
      ),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
