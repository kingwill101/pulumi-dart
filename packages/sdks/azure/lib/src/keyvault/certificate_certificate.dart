// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificate({
  /// The base64-encoded certificate contents.
  required final pulumi.Input<String> contents,

  /// The password associated with the certificate.
  ///
  /// &gt; **NOTE:** A PEM certificate is already base64 encoded. To successfully import, the `contents` property should include a PEM encoded X509 certificate and a privateKey in pkcs8 format. There should only be linux style `\n` line endings and the whole block should have the PEM begin/end blocks around the certificate data and the private key data.
  ///
  /// To convert a private key to pkcs8 format with openssl use:
  /// ```shell
  /// openssl pkcs8 -topk8 -nocrypt -in private_key.pem > private_key_pk8.pem
  /// ```
  ///
  /// The PEM content should look something like:
  /// ```text
  /// -----BEGIN CERTIFICATE-----
  /// aGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8K
  /// :
  /// aGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8KaGVsbG8K
  /// -----END CERTIFICATE-----
  /// -----BEGIN PRIVATE KEY-----
  /// d29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQK
  /// :
  /// d29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQKd29ybGQK
  /// -----END PRIVATE KEY-----
  /// ```
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contents': contents, 'password': ?password};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contents: pulumi.decodeInput(map['contents'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
