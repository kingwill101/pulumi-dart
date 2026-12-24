// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountCustomerManagedKey({
  /// The Client ID of the User Assigned Identity that has access to the key. This property only needs to be specified when there're multiple identities attached to the Cognitive Account.
  ///
  /// &gt; **Note:** When `projectManagementEnabled` is set to `true`, removing this block forces a new resource to be created.
  final pulumi.Input<String?>? identityClientId,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Cognitive Account.
  required final pulumi.Input<String> keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'keyVaultKeyId': keyVaultKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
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
