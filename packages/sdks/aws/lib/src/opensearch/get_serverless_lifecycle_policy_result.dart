// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerlessLifecyclePolicy.
class const GetServerlessLifecyclePolicyResult({
  /// Date the lifecycle policy was created.
  final String? createdDate,

  /// Description of the policy. Typically used to store information about the permissions defined in the policy.
  final String? description,
  final String? id,

  /// Date the lifecycle policy was last modified.
  final String? lastModifiedDate,
  final String? name,

  /// JSON policy document to use as the content for the new policy.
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
