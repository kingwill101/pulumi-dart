// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Oracle SSL configuration information.
class const OracleSslConfigResponse({
  /// Input only. PEM-encoded certificate of the CA that signed the source database server's certificate.
  required final pulumi.Input<String> caCertificate,

  /// Indicates whether the ca_certificate field has been set for this Connection-Profile.
  required final pulumi.Input<bool> caCertificateSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': caCertificate,
      'caCertificateSet': caCertificateSet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      caCertificateSet: pulumi.decodeInput(
        map['caCertificateSet'],
        pulumi.decodeBool,
      ),
    );
  }
}
