// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscriptionIamPolicy.
class const GetSubscriptionIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Computed) The policy data
  final String? policyData,
  final String? project,
  final String? subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'policyData': ?policyData,
      'project': ?project,
      'subscription': ?subscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      subscription: pulumi.decodeOptional(
        map['subscription'],
        pulumi.decodeString,
      ),
    );
  }
}
