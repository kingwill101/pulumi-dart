// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_client_certificate_certificate_authority.dart';
import 'get_client_certificate_filter.dart';

/// Result data returned by getClientCertificate.
class const GetClientCertificateResult({
  /// The Client Certificate PEM.
  final String? certificate,

  /// Certificate Authority used to issue the Client Certificate.
  final GetClientCertificateCertificateAuthority? certificateAuthority,

  /// Client Certificate Tag
  final String? clientCertificateId,

  /// Common Name of the Client Certificate.
  final String? commonName,

  /// Country, provided by the CSR.
  final String? country,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  final String? csr,

  /// Date that the Client Certificate expires.
  final String? expiresOn,
  final GetClientCertificateFilter? filter,

  /// Unique identifier of the Client Certificate.
  final String? fingerprintSha256,

  /// Client Certificate Tag
  final String? id,

  /// Date that the Client Certificate was issued by the Certificate Authority.
  final String? issuedOn,

  /// Location, provided by the CSR.
  final String? location,

  /// Organization, provided by the CSR.
  final String? organization,

  /// Organizational Unit, provided by the CSR.
  final String? organizationalUnit,

  /// The serial number on the created Client Certificate.
  final String? serialNumber,

  /// The type of hash used for the Client Certificate..
  final String? signature,

  /// Subject Key Identifier.
  final String? ski,

  /// State, provided by the CSR.
  final String? state,

  /// Client Certificates may be active or revoked, and the pending*reactivation or pending*revocation represent in-progress asynchronous transitions.
  /// Available values: "active", "pending*reactivation", "pending*revocation", "revoked".
  final String? status,

  /// The number of days the Client Certificate will be valid after the issuedOn date.
  final int? validityDays,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateAuthority': ?certificateAuthority?.toMap(),
      'clientCertificateId': ?clientCertificateId,
      'commonName': ?commonName,
      'country': ?country,
      'csr': ?csr,
      'expiresOn': ?expiresOn,
      'filter': ?filter?.toMap(),
      'fingerprintSha256': ?fingerprintSha256,
      'id': ?id,
      'issuedOn': ?issuedOn,
      'location': ?location,
      'organization': ?organization,
      'organizationalUnit': ?organizationalUnit,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'ski': ?ski,
      'state': ?state,
      'status': ?status,
      'validityDays': ?validityDays,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeNullableObject(
        map['certificateAuthority'],
        GetClientCertificateCertificateAuthority.fromMap,
      ),
      clientCertificateId: pulumi.decodeOptional(
        map['clientCertificateId'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeOptional(map['commonName'], pulumi.decodeString),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      csr: pulumi.decodeOptional(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetClientCertificateFilter.fromMap,
      ),
      fingerprintSha256: pulumi.decodeOptional(
        map['fingerprintSha256'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuedOn: pulumi.decodeOptional(map['issuedOn'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptional(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      ski: pulumi.decodeOptional(map['ski'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      validityDays: pulumi.decodeOptional(
        map['validityDays'],
        pulumi.decodeInt,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
