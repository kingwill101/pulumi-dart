// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryCertificateBasedAuthProperties({
  /// ARN of the certificate manager private certificate authority (ACM-PCA) that is used for certificate-based authentication.
  final pulumi.Input<String?>? certificateAuthorityArn,

  /// Status of certificate-based authentication. Default `DISABLED`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArn': ?certificateAuthorityArn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityArn: pulumi.decodeOptionalInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
