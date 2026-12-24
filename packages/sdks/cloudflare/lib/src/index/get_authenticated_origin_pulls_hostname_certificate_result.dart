// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthenticatedOriginPullsHostnameCertificate.
class const GetAuthenticatedOriginPullsHostnameCertificateResult({
  /// The hostname certificate.
  final String? certificate,

  /// Identifier.
  final String? certificateId,

  /// The date when the certificate expires.
  final String? expiresOn,

  /// Identifier.
  final String? id,

  /// The certificate authority that issued the certificate.
  final String? issuer,

  /// The serial number on the uploaded certificate.
  final String? serialNumber,

  /// The type of hash used for the certificate.
  final String? signature,

  /// Status of the certificate or the association.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final String? status,

  /// The time when the certificate was uploaded.
  final String? uploadedOn,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateId': ?certificateId,
      'expiresOn': ?expiresOn,
      'id': ?id,
      'issuer': ?issuer,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'status': ?status,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptional(map['uploadedOn'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
