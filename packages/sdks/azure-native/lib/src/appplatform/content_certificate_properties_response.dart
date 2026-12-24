// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of certificate imported from key vault.
class const ContentCertificatePropertiesResponse({
  /// The activate date of certificate.
  required final pulumi.Input<String> activateDate,

  /// The domain list of certificate.
  required final pulumi.Input<List<String>> dnsNames,

  /// The expiration date of certificate.
  required final pulumi.Input<String> expirationDate,

  /// The issue date of certificate.
  required final pulumi.Input<String> issuedDate,

  /// The issuer of certificate.
  required final pulumi.Input<String> issuer,

  /// Provisioning state of the Certificate
  required final pulumi.Input<String> provisioningState,

  /// The subject name of certificate.
  required final pulumi.Input<String> subjectName,

  /// The thumbprint of certificate.
  required final pulumi.Input<String> thumbprint,

  /// The type of the certificate source.
  /// Expected value is 'ContentCertificate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activateDate': activateDate,
      'dnsNames': dnsNames,
      'expirationDate': expirationDate,
      'issuedDate': issuedDate,
      'issuer': issuer,
      'provisioningState': provisioningState,
      'subjectName': subjectName,
      'thumbprint': thumbprint,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activateDate: pulumi.decodeInput(
        map['activateDate'],
        pulumi.decodeString,
      ),
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      issuedDate: pulumi.decodeInput(map['issuedDate'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeInput(map['subjectName'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
