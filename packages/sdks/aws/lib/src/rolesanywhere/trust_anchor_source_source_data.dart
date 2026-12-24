// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustAnchorSourceSourceData({
  /// The ARN of an ACM Private Certificate Authority.
  final pulumi.Input<String?>? acmPcaArn,
  final pulumi.Input<String?>? x509CertificateData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acmPcaArn': ?acmPcaArn,
      'x509CertificateData': ?x509CertificateData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acmPcaArn: pulumi.decodeOptionalInput(
        map['acmPcaArn'],
        pulumi.decodeString,
      ),
      x509CertificateData: pulumi.decodeOptionalInput(
        map['x509CertificateData'],
        pulumi.decodeString,
      ),
    );
  }
}
