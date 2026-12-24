// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration to set up an ICA.
class const CertificateAuthorityConfiguration({
  /// Crypto type: ECC.
  required final pulumi.Input<dynamic> keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyType': keyType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(keyType: pulumi.decodeInput(map['keyType'], (value) => value));
  }
}
