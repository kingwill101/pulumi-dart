// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthConfigClientCertificate({
  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines.
  required final pulumi.Input<String> encryptedPrivateKey,

  /// 'passphrase' should be left unset if private key is not encrypted.
  /// Note that 'passphrase' is not the password for web server, but an extra layer of security to protected private key.
  final pulumi.Input<String?>? passphrase,

  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines.
  required final pulumi.Input<String> sslCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedPrivateKey': encryptedPrivateKey,
      'passphrase': ?passphrase,
      'sslCertificate': sslCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedPrivateKey: pulumi.decodeInput(
        map['encryptedPrivateKey'],
        pulumi.decodeString,
      ),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      sslCertificate: pulumi.decodeInput(
        map['sslCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
