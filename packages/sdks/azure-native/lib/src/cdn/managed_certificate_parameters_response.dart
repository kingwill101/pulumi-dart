// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed Certificate used for https
class const ManagedCertificateParametersResponse({
  /// Certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// Subject name in the certificate.
  required final pulumi.Input<String> subject,

  /// The type of the secret resource.
  /// Expected value is 'ManagedCertificate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'subject': subject,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
