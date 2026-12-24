// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsFoxItStixSettingsSsl({
  /// The encoded private key. The string should be a private key in PEM format,
  /// and should include the begin header and end footer lines. It may also
  /// include newlines.
  /// Example:
  /// -----BEGIN RSA PRIVATE KEY-----
  /// Proc-Type: 4,ENCRYPTED
  /// DEK-Info: DES-EDE3-CBC,F23074E02CF47304
  /// -----END RSA PRIVATE KEY-----
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? encodedPrivateKey,

  /// The encoded SSL certificate. The string should be an SSL certificate in
  /// PEM format, and should include the begin header and end footer lines. It
  /// may also include newlines.
  /// Example:
  /// -----BEGIN CERTIFICATE-----
  /// -----END CERTIFICATE-----
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? sslCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encodedPrivateKey': ?encodedPrivateKey,
      'sslCertificate': ?sslCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encodedPrivateKey: pulumi.decodeOptionalInput(
        map['encodedPrivateKey'],
        pulumi.decodeString,
      ),
      sslCertificate: pulumi.decodeOptionalInput(
        map['sslCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
