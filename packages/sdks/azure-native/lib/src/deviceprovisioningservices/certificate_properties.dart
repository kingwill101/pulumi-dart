// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The description of an X509 CA Certificate.
class const CertificateProperties({
  /// base-64 representation of X509 certificate .cer file or just .pem file content.
  final pulumi.Input<String?>? certificate,

  /// Determines whether certificate has been verified.
  final pulumi.Input<bool?>? isVerified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'isVerified': ?isVerified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      isVerified: pulumi.decodeOptionalInput(
        map['isVerified'],
        pulumi.decodeBool,
      ),
    );
  }
}
