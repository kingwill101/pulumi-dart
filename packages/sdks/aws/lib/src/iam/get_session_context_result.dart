// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSessionContext.
class const GetSessionContextResult({
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IAM source role ARN if `arn` corresponds to an STS assumed role. Otherwise, `issuerArn` is equal to `arn`.
  final String? issuerArn,

  /// Unique identifier of the IAM role that issues the STS assumed role.
  final String? issuerId,

  /// Name of the source role. Only available if `arn` corresponds to an STS assumed role.
  final String? issuerName,

  /// Name of the STS session. Only available if `arn` corresponds to an STS assumed role.
  final String? sessionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'issuerArn': ?issuerArn,
      'issuerId': ?issuerId,
      'issuerName': ?issuerName,
      'sessionName': ?sessionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuerArn: pulumi.decodeOptional(map['issuerArn'], pulumi.decodeString),
      issuerId: pulumi.decodeOptional(map['issuerId'], pulumi.decodeString),
      issuerName: pulumi.decodeOptional(map['issuerName'], pulumi.decodeString),
      sessionName: pulumi.decodeOptional(
        map['sessionName'],
        pulumi.decodeString,
      ),
    );
  }
}
