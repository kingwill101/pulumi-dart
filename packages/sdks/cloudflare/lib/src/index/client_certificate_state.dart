// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_certificate_certificate_authority.dart';

/// Input properties used for looking up and filtering ClientCertificate resources.
class const ClientCertificateState({
  /// The Client Certificate PEM.
  final pulumi.Input<String?>? certificate,

  /// Certificate Authority used to issue the Client Certificate.
  final pulumi.Input<ClientCertificateCertificateAuthority?>?
  certificateAuthority,

  /// Common Name of the Client Certificate.
  final pulumi.Input<String?>? commonName,

  /// Country, provided by the CSR.
  final pulumi.Input<String?>? country,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  final pulumi.Input<String?>? csr,

  /// Date that the Client Certificate expires.
  final pulumi.Input<String?>? expiresOn,

  /// Unique identifier of the Client Certificate.
  final pulumi.Input<String?>? fingerprintSha256,

  /// Date that the Client Certificate was issued by the Certificate Authority.
  final pulumi.Input<String?>? issuedOn,

  /// Location, provided by the CSR.
  final pulumi.Input<String?>? location,

  /// Organization, provided by the CSR.
  final pulumi.Input<String?>? organization,

  /// Organizational Unit, provided by the CSR.
  final pulumi.Input<String?>? organizationalUnit,
  final pulumi.Input<bool?>? reactivate,

  /// The serial number on the created Client Certificate.
  final pulumi.Input<String?>? serialNumber,

  /// The type of hash used for the Client Certificate..
  final pulumi.Input<String?>? signature,

  /// Subject Key Identifier.
  final pulumi.Input<String?>? ski,

  /// State, provided by the CSR.
  final pulumi.Input<String?>? state,

  /// Client Certificates may be active or revoked, and the pending*reactivation or pending*revocation represent in-progress asynchronous transitions.
  /// Available values: "active", "pending*reactivation", "pending*revocation", "revoked".
  final pulumi.Input<String?>? status,

  /// The number of days the Client Certificate will be valid after the issuedOn date.
  final pulumi.Input<int?>? validityDays,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            ClientCertificateCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'commonName': ?commonName,
      'country': ?country,
      'csr': ?csr,
      'expiresOn': ?expiresOn,
      'fingerprintSha256': ?fingerprintSha256,
      'issuedOn': ?issuedOn,
      'location': ?location,
      'organization': ?organization,
      'organizationalUnit': ?organizationalUnit,
      'reactivate': ?reactivate,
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
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        ClientCertificateCertificateAuthority.fromMap,
      ),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      fingerprintSha256: pulumi.decodeOptionalInput(
        map['fingerprintSha256'],
        pulumi.decodeString,
      ),
      issuedOn: pulumi.decodeOptionalInput(
        map['issuedOn'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      reactivate: pulumi.decodeOptionalInput(
        map['reactivate'],
        pulumi.decodeBool,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      ski: pulumi.decodeOptionalInput(map['ski'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      validityDays: pulumi.decodeOptionalInput(
        map['validityDays'],
        pulumi.decodeInt,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
