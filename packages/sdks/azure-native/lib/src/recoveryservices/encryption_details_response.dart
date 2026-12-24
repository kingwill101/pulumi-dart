// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption details for the fabric.
class const EncryptionDetailsResponse({
  /// The key encryption key certificate expiry date.
  final pulumi.Input<String?>? kekCertExpiryDate,

  /// The key encryption key certificate thumbprint.
  final pulumi.Input<String?>? kekCertThumbprint,

  /// The key encryption key state for the Vmm.
  final pulumi.Input<String?>? kekState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kekCertExpiryDate': ?kekCertExpiryDate,
      'kekCertThumbprint': ?kekCertThumbprint,
      'kekState': ?kekState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kekCertExpiryDate: pulumi.decodeOptionalInput(
        map['kekCertExpiryDate'],
        pulumi.decodeString,
      ),
      kekCertThumbprint: pulumi.decodeOptionalInput(
        map['kekCertThumbprint'],
        pulumi.decodeString,
      ),
      kekState: pulumi.decodeOptionalInput(
        map['kekState'],
        pulumi.decodeString,
      ),
    );
  }
}
