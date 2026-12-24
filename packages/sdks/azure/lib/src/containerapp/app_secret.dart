// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSecret({
  /// The identity to use for accessing the Key Vault secret reference. This can either be the Resource ID of a User Assigned Identity, or `System` for the System Assigned Identity.
  ///
  /// &gt; **Note:** `identity` must be used together with `keyVaultSecretId`
  final pulumi.Input<String?>? identity,

  /// The ID of a Key Vault secret. This can be a versioned or version-less ID.
  ///
  /// &gt; **Note:** When using `keyVaultSecretId`, `ignoreChanges` should be used to ignore any changes to `value`.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// The secret name.
  required final pulumi.Input<String> name,

  /// The value for this secret.
  ///
  /// &gt; **Note:** `value` will be ignored if `keyVaultSecretId` and `identity` are provided.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': name,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
