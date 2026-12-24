// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIamRoleAssociation.
class const GetIamRoleAssociationResult({
  /// Amazon Web Services integration configuration settings for the Amazon Web Services Identity and Access Management (IAM) service role.
  final String? awsIntegration,
  final String? iamRoleArn,
  final String? region,
  final String? resourceArn,

  /// Current status of the Amazon Web Services Identity and Access Management (IAM) service role.
  final String? status,

  /// Additional information about the current status of the Amazon Web Services Identity and Access Management (IAM) service role, if applicable.
  final String? statusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIntegration': ?awsIntegration,
      'iamRoleArn': ?iamRoleArn,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'status': ?status,
      'statusReason': ?statusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIntegration: pulumi.decodeOptional(
        map['awsIntegration'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptional(map['iamRoleArn'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptional(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
