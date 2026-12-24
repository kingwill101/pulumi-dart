// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryCertificateBasedAuthProperty({
  /// ARN of the certificate manager private certificate authority (ACM-PCA) that is used for certificate-based authentication.
  required final pulumi.Input<String> certificateAuthorityArn,

  /// Status of SAML 2.0 authentication.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArn': certificateAuthorityArn,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityArn: pulumi.decodeInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
