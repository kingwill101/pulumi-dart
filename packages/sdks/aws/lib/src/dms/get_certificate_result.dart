// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// ARN for the certificate.
  final String? certificateArn,

  /// The date that the certificate was created.
  final String? certificateCreationDate,
  final String? certificateId,

  /// The owner of the certificate.
  final String? certificateOwner,

  /// The contents of a .pem file, which contains an X.509 certificate.
  final String? certificatePem,

  /// The owner of the certificate.
  final String? certificateWallet,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The key length of the cryptographic algorithm being used.
  final int? keyLength,
  final String? region,

  /// The algorithm for the certificate.
  final String? signingAlgorithm,
  final Map<String, String>? tags,

  /// The beginning date that the certificate is valid.
  final String? validFromDate,

  /// The final date that the certificate is valid.
  final String? validToDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'certificateCreationDate': ?certificateCreationDate,
      'certificateId': ?certificateId,
      'certificateOwner': ?certificateOwner,
      'certificatePem': ?certificatePem,
      'certificateWallet': ?certificateWallet,
      'id': ?id,
      'keyLength': ?keyLength,
      'region': ?region,
      'signingAlgorithm': ?signingAlgorithm,
      'tags': ?tags,
      'validFromDate': ?validFromDate,
      'validToDate': ?validToDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      certificateCreationDate: pulumi.decodeOptional(
        map['certificateCreationDate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      certificateOwner: pulumi.decodeOptional(
        map['certificateOwner'],
        pulumi.decodeString,
      ),
      certificatePem: pulumi.decodeOptional(
        map['certificatePem'],
        pulumi.decodeString,
      ),
      certificateWallet: pulumi.decodeOptional(
        map['certificateWallet'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyLength: pulumi.decodeOptional(map['keyLength'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      signingAlgorithm: pulumi.decodeOptional(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validFromDate: pulumi.decodeOptional(
        map['validFromDate'],
        pulumi.decodeString,
      ),
      validToDate: pulumi.decodeOptional(
        map['validToDate'],
        pulumi.decodeString,
      ),
    );
  }
}
