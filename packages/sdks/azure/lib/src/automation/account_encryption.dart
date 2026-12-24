// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountEncryption({
  final pulumi.Input<String?>? keySource,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Automation Account.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The User Assigned Managed Identity ID to be used for accessing the Customer Managed Key for encryption.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySource': ?keySource,
      'keyVaultKeyId': keyVaultKeyId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
