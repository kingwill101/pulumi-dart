// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mcc cache node resource Tls certificate details.
class const MccCacheNodeTlsCertificateResponse({
  /// Mcc cache node Tls certificate status.
  required final pulumi.Input<String> actionRequired,

  /// Mcc cache node Tls certificate file name.
  required final pulumi.Input<String> certificateFileName,

  /// Mcc cache node Tls certificate expiry date.
  required final pulumi.Input<String> expiryDate,

  /// Mcc cache node Tls certificate not before date.
  required final pulumi.Input<String> notBeforeDate,

  /// Mcc cache node Tls certificate subject name.
  required final pulumi.Input<String> subject,

  /// Mcc cache node Tls certificate subject alternate name.
  required final pulumi.Input<String> subjectAltName,

  /// Mcc cache node Tls certificate thumbprint.
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRequired': actionRequired,
      'certificateFileName': certificateFileName,
      'expiryDate': expiryDate,
      'notBeforeDate': notBeforeDate,
      'subject': subject,
      'subjectAltName': subjectAltName,
      'thumbprint': thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRequired: pulumi.decodeInput(
        map['actionRequired'],
        pulumi.decodeString,
      ),
      certificateFileName: pulumi.decodeInput(
        map['certificateFileName'],
        pulumi.decodeString,
      ),
      expiryDate: pulumi.decodeInput(map['expiryDate'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeInput(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAltName: pulumi.decodeInput(
        map['subjectAltName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
