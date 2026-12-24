// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAuthenticatedOriginPullsCertificatesResult({
  /// The zone's leaf certificate.
  required final pulumi.Input<String> certificate,

  /// When the certificate from the authority expires.
  required final pulumi.Input<String> expiresOn,

  /// Identifier.
  required final pulumi.Input<String> id,

  /// The certificate authority that issued the certificate.
  required final pulumi.Input<String> issuer,

  /// The serial number on the uploaded certificate.
  required final pulumi.Input<String> serialNumber,

  /// The type of hash used for the certificate.
  required final pulumi.Input<String> signature,

  /// Status of the certificate activation.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  required final pulumi.Input<String> status,

  /// This is the time the certificate was uploaded.
  required final pulumi.Input<String> uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'expiresOn': expiresOn,
      'id': id,
      'issuer': issuer,
      'serialNumber': serialNumber,
      'signature': signature,
      'status': status,
      'uploadedOn': uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
