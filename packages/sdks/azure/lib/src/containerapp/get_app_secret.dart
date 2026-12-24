// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSecret({
  /// Resource ID for the User Assigned Managed identity to use when pulling from the Container Registry.
  required final pulumi.Input<String> identity,

  /// The ID of a Key Vault secret.
  required final pulumi.Input<String> keyVaultSecretId,

  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// The HTTP Header value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'keyVaultSecretId': keyVaultSecretId,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      keyVaultSecretId: pulumi.decodeInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
