// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseIssuer({
  /// Issuer key fingerprint.
  required final pulumi.Input<String> keyFingerprint,

  /// The key name.
  required final pulumi.Input<String> name,

  /// Asymmetric KMS key from KMS. The KMS key must have a key usage of sign and verify, and support the RSASSA-PSS SHA-256 signing algorithm.
  required final pulumi.Input<String> signKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyFingerprint': keyFingerprint,
      'name': name,
      'signKey': signKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyFingerprint: pulumi.decodeInput(
        map['keyFingerprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      signKey: pulumi.decodeInput(map['signKey'], pulumi.decodeString),
    );
  }
}
