// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  final String? arn,

  /// PEM-encoded certificate value.
  final String? certificate,
  final String? certificateAuthorityArn,

  /// PEM-encoded certificate chain that includes any intermediate certificates and chains up to root CA.
  final String? certificateChain,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificate': ?certificate,
      'certificateAuthorityArn': ?certificateAuthorityArn,
      'certificateChain': ?certificateChain,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateAuthorityArn: pulumi.decodeOptional(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptional(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
