// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key Vault Properties with clientId selection
class const BookshelfKeyVaultPropertiesResponse({
  /// The client ID of the identity to use for accessing the Key Vault. Must be a workload identity assigned to the Bookshelf resource.
  required final pulumi.Input<String> identityClientId,

  /// The Key Name in Key Vault
  required final pulumi.Input<String> keyName,

  /// The Key Vault URI
  required final pulumi.Input<String> keyVaultUri,

  /// The Key Version in Key Vault
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': identityClientId,
      'keyName': keyName,
      'keyVaultUri': keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
