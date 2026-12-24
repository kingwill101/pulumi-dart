// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUserPoolSigningCertificate.
class const GetUserPoolSigningCertificateResult({
  /// Certificate string
  final String? certificate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'id': ?id,
      'region': ?region,
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
    );
  }
}
