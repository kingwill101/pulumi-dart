// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewaySslCertificate({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The Secret ID of (base-64 encoded unencrypted pfx) the `Secret` or `Certificate` object stored in Azure KeyVault.
  required final pulumi.Input<String> keyVaultSecretId,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Public Certificate Data associated with the SSL Certificate.
  required final pulumi.Input<String> publicCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'keyVaultSecretId': keyVaultSecretId,
      'name': name,
      'publicCertData': publicCertData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      keyVaultSecretId: pulumi.decodeInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicCertData: pulumi.decodeInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
