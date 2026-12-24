// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomOriginTrustStoresResult({
  /// The root CA certificate in PEM format. Only root CA certificates are accepted; intermediate and leaf certificates are not supported.
  required final pulumi.Input<String> certificate,

  /// When the certificate expires.
  required final pulumi.Input<String> expiresOn,

  /// Certificate identifier tag.
  required final pulumi.Input<String> id,

  /// The certificate authority that issued the certificate.
  required final pulumi.Input<String> issuer,

  /// The type of hash used for the certificate.
  required final pulumi.Input<String> signature,

  /// Status of the zone's custom SSL.
  /// Available values: "initializing", "pending*deployment", "active", "pending*deletion", "deleted", "expired".
  required final pulumi.Input<String> status,

  /// When the certificate was last modified. Only returned when uploading a certificate.
  required final pulumi.Input<String> updatedAt,

  /// When the certificate was uploaded to Cloudflare.
  required final pulumi.Input<String> uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'expiresOn': expiresOn,
      'id': id,
      'issuer': issuer,
      'signature': signature,
      'status': status,
      'updatedAt': updatedAt,
      'uploadedOn': uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
