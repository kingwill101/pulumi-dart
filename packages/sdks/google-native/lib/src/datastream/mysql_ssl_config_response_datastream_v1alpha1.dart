// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MySQL SSL configuration information.
class const MysqlSslConfigResponseDatastreamV1alpha1({
  /// Input only. PEM-encoded certificate of the CA that signed the source database server's certificate.
  required final pulumi.Input<String> caCertificate,

  /// Indicates whether the ca_certificate field is set.
  required final pulumi.Input<bool> caCertificateSet,

  /// Input only. PEM-encoded certificate that will be used by the replica to authenticate against the source database server. If this field is used then the 'client_key' and the 'ca_certificate' fields are mandatory.
  required final pulumi.Input<String> clientCertificate,

  /// Indicates whether the client_certificate field is set.
  required final pulumi.Input<bool> clientCertificateSet,

  /// Input only. PEM-encoded private key associated with the Client Certificate. If this field is used then the 'client_certificate' and the 'ca_certificate' fields are mandatory.
  required final pulumi.Input<String> clientKey,

  /// Indicates whether the client_key field is set.
  required final pulumi.Input<bool> clientKeySet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': caCertificate,
      'caCertificateSet': caCertificateSet,
      'clientCertificate': clientCertificate,
      'clientCertificateSet': clientCertificateSet,
      'clientKey': clientKey,
      'clientKeySet': clientKeySet,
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
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientCertificateSet: pulumi.decodeInput(
        map['clientCertificateSet'],
        pulumi.decodeBool,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      clientKeySet: pulumi.decodeInput(map['clientKeySet'], pulumi.decodeBool),
    );
  }
}
