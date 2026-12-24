// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] The paths to the mounted TLS Certificates and private key. The paths to the mounted TLS Certificates and private key.
class const TlsCertificatePathsResponse({
  /// The path to the file holding the client or server TLS certificate to use.
  required final pulumi.Input<String> certificatePath,

  /// The path to the file holding the client or server private key.
  required final pulumi.Input<String> privateKeyPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePath': certificatePath,
      'privateKeyPath': privateKeyPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePath: pulumi.decodeInput(
        map['certificatePath'],
        pulumi.decodeString,
      ),
      privateKeyPath: pulumi.decodeInput(
        map['privateKeyPath'],
        pulumi.decodeString,
      ),
    );
  }
}
