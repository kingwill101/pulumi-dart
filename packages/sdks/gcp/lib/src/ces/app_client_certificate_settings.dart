// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppClientCertificateSettings({
  /// The passphrase to decrypt the private key.
  /// Should be left unset if the private key is not encrypted.
  final pulumi.Input<String?>? passphrase,

  /// The name of the SecretManager secret version resource
  /// storing the private key encoded in PEM format.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}
  required final pulumi.Input<String> privateKey,

  /// The TLS certificate encoded in PEM format.
  /// This string must include the begin header and end footer lines.
  required final pulumi.Input<String> tlsCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passphrase': ?passphrase,
      'privateKey': privateKey,
      'tlsCertificate': tlsCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      tlsCertificate: pulumi.decodeInput(
        map['tlsCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
