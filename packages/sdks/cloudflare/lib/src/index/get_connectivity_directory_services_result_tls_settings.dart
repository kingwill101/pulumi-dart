// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectivityDirectoryServicesResultTlsSettings({
  /// TLS certificate verification mode for the connection to the origin.
  required final pulumi.Input<String> certVerificationMode,

  /// UUID of the custom CA certificate or chain.
  required final pulumi.Input<String> certificateAuthority,

  /// UUID of the mTLS client certificate and private key.
  required final pulumi.Input<String> clientCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certVerificationMode': certVerificationMode,
      'certificateAuthority': certificateAuthority,
      'clientCertificate': clientCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certVerificationMode: pulumi.decodeInput(
        map['certVerificationMode'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
