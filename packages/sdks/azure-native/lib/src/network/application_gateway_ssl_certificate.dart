// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL certificates of an application gateway.
class const ApplicationGatewaySslCertificate({
  /// Base-64 encoded pfx certificate. Only applicable in PUT Request.
  final pulumi.Input<String?>? data,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Secret Id of (base-64 encoded unencrypted pfx) 'Secret' or 'Certificate' object stored in KeyVault.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Name of the SSL certificate that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Password for the pfx file specified in data. Only applicable in PUT request.
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'id': ?id,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': ?name,
      'password': ?password,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
