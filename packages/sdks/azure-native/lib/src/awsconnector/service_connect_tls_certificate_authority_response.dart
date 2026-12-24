// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ServiceConnectTlsCertificateAuthority
class const ServiceConnectTlsCertificateAuthorityResponse({
  /// The ARN of the AWS Private Certificate Authority certificate.
  final pulumi.Input<String?>? awsPcaAuthorityArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'awsPcaAuthorityArn': ?awsPcaAuthorityArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsPcaAuthorityArn: pulumi.decodeOptionalInput(
        map['awsPcaAuthorityArn'],
        pulumi.decodeString,
      ),
    );
  }
}
