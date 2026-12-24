// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessIdentityProvidersResultSamlCertificateSetCurrentCertificate({
  /// Indicates whether this is the currently active certificate
  required final pulumi.Input<bool> isCurrent,

  /// Certificate expiration date. Certificates are automatically rotated 30 days before expiration.
  required final pulumi.Input<String> notAfter,

  /// PEM-encoded X.509 certificate containing the public key.
  /// Configure this certificate in your external SAML Identity Provider to enable encryption.
  required final pulumi.Input<String> publicCertificate,

  /// Unique identifier for the certificate
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCurrent': isCurrent,
      'notAfter': notAfter,
      'publicCertificate': publicCertificate,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCurrent: pulumi.decodeInput(map['isCurrent'], pulumi.decodeBool),
      notAfter: pulumi.decodeInput(map['notAfter'], pulumi.decodeString),
      publicCertificate: pulumi.decodeInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
