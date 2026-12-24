// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getJobIamPolicy.
class const GetJobIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? jobId,

  /// (Computed) The policy data
  final String? policyData,
  final String? project,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'jobId': ?jobId,
      'policyData': ?policyData,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobId: pulumi.decodeOptional(map['jobId'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
