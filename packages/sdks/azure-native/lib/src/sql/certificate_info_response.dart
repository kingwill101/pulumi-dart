// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate information
class const CertificateInfoResponse({
  /// The certificate name
  required final pulumi.Input<String> certificateName,

  /// The certificate expiry date
  required final pulumi.Input<String> expiryDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'expiryDate': expiryDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      expiryDate: pulumi.decodeInput(map['expiryDate'], pulumi.decodeString),
    );
  }
}
