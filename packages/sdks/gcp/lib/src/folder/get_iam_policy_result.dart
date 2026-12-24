// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIamPolicy.
class const GetIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,
  final String? folder,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Computed) The policy data
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'folder': ?folder,
      'id': ?id,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
