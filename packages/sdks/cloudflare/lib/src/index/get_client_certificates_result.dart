// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_client_certificates_result_certificate_authority.dart';

class const GetClientCertificatesResult({
  /// The Client Certificate PEM.
  required final pulumi.Input<String> certificate,

  /// Certificate Authority used to issue the Client Certificate.
  required final pulumi.Input<GetClientCertificatesResultCertificateAuthority>
  certificateAuthority,

  /// Common Name of the Client Certificate.
  required final pulumi.Input<String> commonName,

  /// Country, provided by the CSR.
  required final pulumi.Input<String> country,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  required final pulumi.Input<String> csr,

  /// Date that the Client Certificate expires.
  required final pulumi.Input<String> expiresOn,

  /// Unique identifier of the Client Certificate.
  required final pulumi.Input<String> fingerprintSha256,

  /// Client Certificate Tag
  required final pulumi.Input<String> id,

  /// Date that the Client Certificate was issued by the Certificate Authority.
  required final pulumi.Input<String> issuedOn,

  /// Location, provided by the CSR.
  required final pulumi.Input<String> location,

  /// Organization, provided by the CSR.
  required final pulumi.Input<String> organization,

  /// Organizational Unit, provided by the CSR.
  required final pulumi.Input<String> organizationalUnit,

  /// The serial number on the created Client Certificate.
  required final pulumi.Input<String> serialNumber,

  /// The type of hash used for the Client Certificate..
  required final pulumi.Input<String> signature,

  /// Subject Key Identifier.
  required final pulumi.Input<String> ski,

  /// State, provided by the CSR.
  required final pulumi.Input<String> state,

  /// Client Certificates may be active or revoked, and the pending*reactivation or pending*revocation represent in-progress asynchronous transitions.
  /// Available values: "active", "pending*reactivation", "pending*revocation", "revoked".
  required final pulumi.Input<String> status,

  /// The number of days the Client Certificate will be valid after the issuedOn date.
  required final pulumi.Input<int> validityDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'certificateAuthority':
          pulumi.Input.mapInputValue<
            GetClientCertificatesResultCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'commonName': commonName,
      'country': country,
      'csr': csr,
      'expiresOn': expiresOn,
      'fingerprintSha256': fingerprintSha256,
      'id': id,
      'issuedOn': issuedOn,
      'location': location,
      'organization': organization,
      'organizationalUnit': organizationalUnit,
      'serialNumber': serialNumber,
      'signature': signature,
      'ski': ski,
      'state': state,
      'status': status,
      'validityDays': validityDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      certificateAuthority: pulumi.decodeObjectInput(
        map['certificateAuthority'],
        GetClientCertificatesResultCertificateAuthority.fromMap,
      ),
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      csr: pulumi.decodeInput(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      fingerprintSha256: pulumi.decodeInput(
        map['fingerprintSha256'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuedOn: pulumi.decodeInput(map['issuedOn'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      ski: pulumi.decodeInput(map['ski'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      validityDays: pulumi.decodeInput(map['validityDays'], pulumi.decodeInt),
    );
  }
}
