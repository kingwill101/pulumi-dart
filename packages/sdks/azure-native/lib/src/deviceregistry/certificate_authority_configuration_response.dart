// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration to set up an ICA.
class const CertificateAuthorityConfigurationResponse({
  /// Crypto type: ECC.
  required final pulumi.Input<String> keyType,

  /// Certificate subject.
  required final pulumi.Input<String> subject,

  /// Certificate is valid not after this date. Format ISO8601. Generated based on validity period.
  required final pulumi.Input<String> validityNotAfter,

  /// Certificate is valid not before this date. Format ISO8601. Generated based on on validity period.
  required final pulumi.Input<String> validityNotBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyType': keyType,
      'subject': subject,
      'validityNotAfter': validityNotAfter,
      'validityNotBefore': validityNotBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      validityNotAfter: pulumi.decodeInput(
        map['validityNotAfter'],
        pulumi.decodeString,
      ),
      validityNotBefore: pulumi.decodeInput(
        map['validityNotBefore'],
        pulumi.decodeString,
      ),
    );
  }
}
