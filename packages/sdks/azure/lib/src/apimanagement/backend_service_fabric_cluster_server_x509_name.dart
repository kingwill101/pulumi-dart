// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendServiceFabricClusterServerX509Name({
  /// The thumbprint for the issuer of the certificate.
  required final pulumi.Input<String> issuerCertificateThumbprint,

  /// The common name of the certificate.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerCertificateThumbprint': issuerCertificateThumbprint,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerCertificateThumbprint: pulumi.decodeInput(
        map['issuerCertificateThumbprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
