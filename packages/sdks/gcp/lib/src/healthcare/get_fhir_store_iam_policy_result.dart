// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFhirStoreIamPolicy.
class const GetFhirStoreIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,
  final String? fhirStoreId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Computed) The policy data
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'fhirStoreId': ?fhirStoreId,
      'id': ?id,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fhirStoreId: pulumi.decodeOptional(
        map['fhirStoreId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
