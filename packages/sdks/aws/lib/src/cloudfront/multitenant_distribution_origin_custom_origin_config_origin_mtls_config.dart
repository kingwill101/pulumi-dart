// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionOriginCustomOriginConfigOriginMtlsConfig({
  /// ARN of the ACM certificate to use for mutual TLS authentication with the origin. The certificate must have Extended Key Usage set to TLS Client Authentication.
  required final pulumi.Input<String> clientCertificateArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientCertificateArn': clientCertificateArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificateArn: pulumi.decodeInput(
        map['clientCertificateArn'],
        pulumi.decodeString,
      ),
    );
  }
}
