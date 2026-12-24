// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewaySslCertificate({
  /// The base64-encoded PFX certificate data. Required if `keyVaultSecretId` is not set.
  ///
  /// &gt; **Note:** When specifying a file, use `data = filebase64("path/to/file")` to encode the contents of that file.
  final pulumi.Input<String?>? data,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Secret ID of the (base-64 encoded unencrypted pfx) `Secret` or `Certificate` object stored in Azure KeyVault. You need to enable soft delete for Key Vault to use this feature. Required if `data` is not set.
  ///
  /// &gt; **Note:** To implement certificate rotation, the `azure.keyvault.Secret` attribute `versionlessId` should be used, although `id` is also supported.
  ///
  /// &gt; **Note:** TLS termination with Key Vault certificates is limited to the [v2 SKUs](https://docs.microsoft.com/azure/application-gateway/key-vault-certs).
  ///
  /// &gt; **Note:** For TLS termination with Key Vault certificates to work properly, an existing user-assigned managed identity, which Application Gateway uses to retrieve certificates from Key Vault, should be defined via `identity` block. Additionally, access policies in the Key Vault to allow the identity to be granted *get* access to the secret should be defined.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// The Name of the SSL certificate that is unique within this Application Gateway
  required final pulumi.Input<String> name,

  /// Password for the pfx file specified in data. Required if `data` is set.
  final pulumi.Input<String?>? password,

  /// The Public Certificate Data associated with the SSL Certificate.
  final pulumi.Input<String?>? publicCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'id': ?id,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': name,
      'password': ?password,
      'publicCertData': ?publicCertData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      publicCertData: pulumi.decodeOptionalInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
