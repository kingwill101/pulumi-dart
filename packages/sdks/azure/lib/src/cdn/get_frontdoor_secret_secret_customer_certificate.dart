// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorSecretSecretCustomerCertificate({
  /// The key vault certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// The key vault certificate ID.
  required final pulumi.Input<String> keyVaultCertificateId,

  /// One or more `subject alternative names` contained within the key vault certificate.
  required final pulumi.Input<List<String>> subjectAlternativeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'keyVaultCertificateId': keyVaultCertificateId,
      'subjectAlternativeNames': subjectAlternativeNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      keyVaultCertificateId: pulumi.decodeInput(
        map['keyVaultCertificateId'],
        pulumi.decodeString,
      ),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
