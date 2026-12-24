// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message contains the transport layer information to verify the proxy server.
class const GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfoResponse({
  /// PEM encoded CA certificate associated with the proxy server certificate.
  required final pulumi.Input<String> serverCaCertPem,

  /// Optional. PEM encoded CA certificate associated with the certificate used by proxy server for SSL decryption.
  required final pulumi.Input<String> sslDecryptCaCertPem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverCaCertPem': serverCaCertPem,
      'sslDecryptCaCertPem': sslDecryptCaCertPem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverCaCertPem: pulumi.decodeInput(
        map['serverCaCertPem'],
        pulumi.decodeString,
      ),
      sslDecryptCaCertPem: pulumi.decodeInput(
        map['sslDecryptCaCertPem'],
        pulumi.decodeString,
      ),
    );
  }
}
