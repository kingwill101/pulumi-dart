// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatasetIamPolicy.
class const GetDatasetIamPolicyResult({
  final String? datasetId,

  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Computed) The policy data
  final String? policyData,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': ?datasetId,
      'etag': ?etag,
      'id': ?id,
      'policyData': ?policyData,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptional(map['datasetId'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
