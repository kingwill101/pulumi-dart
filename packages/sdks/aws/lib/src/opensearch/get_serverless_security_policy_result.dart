// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerlessSecurityPolicy.
class const GetServerlessSecurityPolicyResult({
  /// Date the security policy was created.
  final String? createdDate,

  /// Description of the security policy.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date the security policy was last modified.
  final String? lastModifiedDate,
  final String? name,

  /// JSON policy document without any whitespaces.
  final String? policy,

  /// Version of the policy.
  final String? policyVersion,
  final String? region,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'description': ?description,
      'id': ?id,
      'lastModifiedDate': ?lastModifiedDate,
      'name': ?name,
      'policy': ?policy,
      'policyVersion': ?policyVersion,
      'region': ?region,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      policyVersion: pulumi.decodeOptional(
        map['policyVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
