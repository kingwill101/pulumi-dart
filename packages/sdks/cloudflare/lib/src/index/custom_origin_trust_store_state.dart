// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomOriginTrustStore resources.
class const CustomOriginTrustStoreState({
  /// The root CA certificate in PEM format. Only root CA certificates are accepted; intermediate and leaf certificates are not supported.
  final pulumi.Input<String?>? certificate,

  /// When the certificate expires.
  final pulumi.Input<String?>? expiresOn,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// Status of the zone's custom SSL.
  /// Available values: "initializing", "pending*deployment", "active", "pending*deletion", "deleted", "expired".
  final pulumi.Input<String?>? status,

  /// When the certificate was last modified. Only returned when uploading a certificate.
  final pulumi.Input<String?>? updatedAt,

  /// When the certificate was uploaded to Cloudflare.
  final pulumi.Input<String?>? uploadedOn,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'expiresOn': ?expiresOn,
      'issuer': ?issuer,
      'signature': ?signature,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
