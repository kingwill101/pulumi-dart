// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPolicy.
class const GetAccessPolicyAccesscontextmanagerV1betaResult({
  /// Resource name of the `AccessPolicy`. Format: `accessPolicies/{policy_id}`
  final String? name,

  /// The parent of this `AccessPolicy` in the Cloud Resource Hierarchy. Currently immutable once created. Format: `organizations/{organization_id}`
  final String? parent,

  /// Human readable title. Does not affect behavior.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'parent': ?parent, 'title': ?title};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
