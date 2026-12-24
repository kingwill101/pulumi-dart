// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessIdentityProviderSamlCertificateSetCurrentCertificate({
  /// Indicates whether this is the currently active certificate
  final pulumi.Input<bool?>? isCurrent,

  /// Certificate expiration date. Certificates are automatically rotated 30 days before expiration.
  final pulumi.Input<String?>? notAfter,

  /// PEM-encoded X.509 certificate containing the public key.
  /// Configure this certificate in your external SAML Identity Provider to enable encryption.
  final pulumi.Input<String?>? publicCertificate,

  /// Unique identifier for the certificate
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCurrent': ?isCurrent,
      'notAfter': ?notAfter,
      'publicCertificate': ?publicCertificate,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCurrent: pulumi.decodeOptionalInput(
        map['isCurrent'],
        pulumi.decodeBool,
      ),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      publicCertificate: pulumi.decodeOptionalInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
