// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InboundSamlConfigIdpConfigIdpCertificate({
  /// The IdP's x509 certificate.
  final pulumi.Input<String?>? x509Certificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x509Certificate': ?x509Certificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x509Certificate: pulumi.decodeOptionalInput(
        map['x509Certificate'],
        pulumi.decodeString,
      ),
    );
  }
}
