// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL configuration information.
class const SslConfigResponseDatamigrationV1beta1({
  /// Input only. The x509 PEM-encoded certificate of the CA that signed the source database server's certificate. The replica will use this certificate to verify it's connecting to the right host.
  required final pulumi.Input<String> caCertificate,

  /// Input only. The x509 PEM-encoded certificate that will be used by the replica to authenticate against the source database server.If this field is used then the 'client_key' field is mandatory.
  required final pulumi.Input<String> clientCertificate,

  /// Input only. The unencrypted PKCS#1 or PKCS#8 PEM-encoded private key associated with the Client Certificate. If this field is used then the 'client_certificate' field is mandatory.
  required final pulumi.Input<String> clientKey,

  /// The ssl config type according to 'client_key', 'client_certificate' and 'ca_certificate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': caCertificate,
      'clientCertificate': clientCertificate,
      'clientKey': clientKey,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
