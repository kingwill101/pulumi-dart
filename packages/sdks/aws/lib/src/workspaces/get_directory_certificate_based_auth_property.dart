// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetDirectoryCertificateBasedAuthProperty {
  /// ARN of the certificate manager private certificate authority (ACM-PCA) that is used for certificate-based authentication.
  final pulumi.Input<String> certificateAuthorityArn;
  /// Status of SAML 2.0 authentication.
  final pulumi.Input<String> status;

  /// Creates a new [GetDirectoryCertificateBasedAuthProperty].
  /// [certificateAuthorityArn] ARN of the certificate manager private certificate authority (ACM-PCA) that is used for certificate-based authentication.
  /// [status] Status of SAML 2.0 authentication.
  const GetDirectoryCertificateBasedAuthProperty({
    required this.certificateAuthorityArn,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArn': certificateAuthorityArn,
      'status': status,
    };
  }

  factory GetDirectoryCertificateBasedAuthProperty.fromMap(Map<String, dynamic> map) {
    return GetDirectoryCertificateBasedAuthProperty(
      certificateAuthorityArn: pulumi.Input.fromValue(map['certificateAuthorityArn'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
    );
  }
}
