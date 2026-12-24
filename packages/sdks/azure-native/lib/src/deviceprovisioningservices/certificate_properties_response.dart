// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The description of an X509 CA Certificate.
class const CertificatePropertiesResponse({
  /// base-64 representation of X509 certificate .cer file or just .pem file content.
  final pulumi.Input<String?>? certificate,

  /// The certificate's creation date and time.
  required final pulumi.Input<String> created,

  /// The certificate's expiration date and time.
  required final pulumi.Input<String> expiry,

  /// Determines whether certificate has been verified.
  final pulumi.Input<bool?>? isVerified,

  /// The certificate's subject name.
  required final pulumi.Input<String> subject,

  /// The certificate's thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// The certificate's last update date and time.
  required final pulumi.Input<String> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'created': created,
      'expiry': expiry,
      'isVerified': ?isVerified,
      'subject': subject,
      'thumbprint': thumbprint,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
      isVerified: pulumi.decodeOptionalInput(
        map['isVerified'],
        pulumi.decodeBool,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeString),
    );
  }
}
