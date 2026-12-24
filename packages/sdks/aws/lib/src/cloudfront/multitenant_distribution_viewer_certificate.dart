// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionViewerCertificate({
  /// ARN of the AWS Certificate Manager certificate that you wish to use with this distribution. Required when using a custom SSL certificate.
  final pulumi.Input<String?>? acmCertificateArn,

  /// Whether to use the CloudFront default certificate. Cannot be used with `acmCertificateArn`.
  final pulumi.Input<bool?>? cloudfrontDefaultCertificate,

  /// Minimum version of the SSL protocol that you want CloudFront to use for HTTPS connections. Default: `TLSv1`.
  final pulumi.Input<String?>? minimumProtocolVersion,

  /// How you want CloudFront to serve HTTPS requests. Valid values are `sni-only` and `vip`. Required when `acmCertificateArn` is specified.
  final pulumi.Input<String?>? sslSupportMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acmCertificateArn': ?acmCertificateArn,
      'cloudfrontDefaultCertificate': ?cloudfrontDefaultCertificate,
      'minimumProtocolVersion': ?minimumProtocolVersion,
      'sslSupportMethod': ?sslSupportMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acmCertificateArn: pulumi.decodeOptionalInput(
        map['acmCertificateArn'],
        pulumi.decodeString,
      ),
      cloudfrontDefaultCertificate: pulumi.decodeOptionalInput(
        map['cloudfrontDefaultCertificate'],
        pulumi.decodeBool,
      ),
      minimumProtocolVersion: pulumi.decodeOptionalInput(
        map['minimumProtocolVersion'],
        pulumi.decodeString,
      ),
      sslSupportMethod: pulumi.decodeOptionalInput(
        map['sslSupportMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
