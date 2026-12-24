// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDomainIdentity.
class const GetDomainIdentityResult({
  /// ARN of the domain identity.
  final String? arn,
  final String? domain,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Code which when added to the domain as a TXT record will signal to SES that the owner of the domain has authorized SES to act on their behalf.
  final String? verificationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domain': ?domain,
      'id': ?id,
      'region': ?region,
      'verificationToken': ?verificationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      verificationToken: pulumi.decodeOptional(
        map['verificationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
