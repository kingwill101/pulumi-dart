// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKeyRingIamPolicy.
class const GetKeyRingIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyRingId,

  /// (Computed) The policy data
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'keyRingId': ?keyRingId,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyRingId: pulumi.decodeOptional(map['keyRingId'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
