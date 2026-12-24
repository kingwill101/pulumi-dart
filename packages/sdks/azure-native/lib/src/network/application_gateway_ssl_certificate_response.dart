// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL certificates of an application gateway.
class const ApplicationGatewaySslCertificateResponse({
  /// Base-64 encoded pfx certificate. Only applicable in PUT Request.
  final pulumi.Input<String?>? data,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Secret Id of (base-64 encoded unencrypted pfx) 'Secret' or 'Certificate' object stored in KeyVault.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Name of the SSL certificate that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Password for the pfx file specified in data. Only applicable in PUT request.
  final pulumi.Input<String?>? password,

  /// The provisioning state of the SSL certificate resource.
  required final pulumi.Input<String> provisioningState,

  /// Base-64 encoded Public cert data corresponding to pfx specified in data. Only applicable in GET request.
  required final pulumi.Input<String> publicCertData,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'etag': etag,
      'id': ?id,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': ?name,
      'password': ?password,
      'provisioningState': provisioningState,
      'publicCertData': publicCertData,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicCertData: pulumi.decodeInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
