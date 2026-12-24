// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthenticatedOriginPulls.
class const GetAuthenticatedOriginPullsResult({
  /// Identifier.
  final String? certId,

  /// Status of the certificate or the association.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final String? certStatus,

  /// The time when the certificate was updated.
  final String? certUpdatedAt,

  /// The time when the certificate was uploaded.
  final String? certUploadedOn,

  /// The hostname certificate.
  final String? certificate,

  /// The time when the certificate was created.
  final String? createdAt,

  /// Indicates whether hostname-level authenticated origin pulls is enabled. A null value voids the association.
  final bool? enabled,

  /// The date when the certificate expires.
  final String? expiresOn,

  /// The hostname on the origin for which the client certificate uploaded will be used.
  final String? hostname,

  /// The certificate authority that issued the certificate.
  final String? issuer,

  /// The serial number on the uploaded certificate.
  final String? serialNumber,

  /// The type of hash used for the certificate.
  final String? signature,

  /// Status of the certificate or the association.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final String? status,

  /// The time when the certificate was updated.
  final String? updatedAt,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certId': ?certId,
      'certStatus': ?certStatus,
      'certUpdatedAt': ?certUpdatedAt,
      'certUploadedOn': ?certUploadedOn,
      'certificate': ?certificate,
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'expiresOn': ?expiresOn,
      'hostname': ?hostname,
      'issuer': ?issuer,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certId: pulumi.decodeOptional(map['certId'], pulumi.decodeString),
      certStatus: pulumi.decodeOptional(map['certStatus'], pulumi.decodeString),
      certUpdatedAt: pulumi.decodeOptional(
        map['certUpdatedAt'],
        pulumi.decodeString,
      ),
      certUploadedOn: pulumi.decodeOptional(
        map['certUploadedOn'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
