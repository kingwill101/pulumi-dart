// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] The paths to the mounted TLS Certificates and private key. The paths to the mounted TLS Certificates and private key.
class const TlsCertificatePaths({
  /// The path to the file holding the client or server TLS certificate to use.
  final pulumi.Input<String?>? certificatePath,

  /// The path to the file holding the client or server private key.
  final pulumi.Input<String?>? privateKeyPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePath': ?certificatePath,
      'privateKeyPath': ?privateKeyPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePath: pulumi.decodeOptionalInput(
        map['certificatePath'],
        pulumi.decodeString,
      ),
      privateKeyPath: pulumi.decodeOptionalInput(
        map['privateKeyPath'],
        pulumi.decodeString,
      ),
    );
  }
}
