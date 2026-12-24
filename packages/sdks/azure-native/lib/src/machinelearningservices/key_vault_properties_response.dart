// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer Key vault properties.
class const KeyVaultPropertiesResponse({
  /// Currently, we support only SystemAssigned MSI.
  /// We need this when we support UserAssignedIdentities
  final pulumi.Input<String?>? identityClientId,

  /// KeyVault key identifier to encrypt the data
  required final pulumi.Input<String> keyIdentifier,

  /// KeyVault Arm Id that contains the data encryption key
  required final pulumi.Input<String> keyVaultArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'keyIdentifier': keyIdentifier,
      'keyVaultArmId': keyVaultArmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyIdentifier: pulumi.decodeInput(
        map['keyIdentifier'],
        pulumi.decodeString,
      ),
      keyVaultArmId: pulumi.decodeInput(
        map['keyVaultArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
