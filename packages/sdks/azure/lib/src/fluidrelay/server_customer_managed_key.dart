// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerCustomerManagedKey({
  /// The Key Vault Key Id that will be used to encrypt the Fluid Relay Server.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The User Assigned Managed Identity ID to be used for accessing the Customer Managed Key for encryption.
  required final pulumi.Input<String> userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': keyVaultKeyId,
      'userAssignedIdentityId': userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
