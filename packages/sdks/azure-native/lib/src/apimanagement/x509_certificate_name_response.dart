// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of server X509Names.
class const X509CertificateNameResponse({
  /// Thumbprint for the Issuer of the Certificate.
  final pulumi.Input<String?>? issuerCertificateThumbprint,

  /// Common Name of the Certificate.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerCertificateThumbprint': ?issuerCertificateThumbprint,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerCertificateThumbprint: pulumi.decodeOptionalInput(
        map['issuerCertificateThumbprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
