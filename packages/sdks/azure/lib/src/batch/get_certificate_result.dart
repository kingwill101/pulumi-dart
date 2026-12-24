// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  final String? accountName,

  /// The format of the certificate, such as `Cer` or `Pfx`.
  final String? format,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The public key of the certificate.
  final String? publicData,
  final String? resourceGroupName,

  /// The thumbprint of the certificate.
  final String? thumbprint,

  /// The algorithm of the certificate thumbprint.
  final String? thumbprintAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'format': ?format,
      'id': ?id,
      'name': ?name,
      'publicData': ?publicData,
      'resourceGroupName': ?resourceGroupName,
      'thumbprint': ?thumbprint,
      'thumbprintAlgorithm': ?thumbprintAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicData: pulumi.decodeOptional(map['publicData'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      thumbprintAlgorithm: pulumi.decodeOptional(
        map['thumbprintAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
