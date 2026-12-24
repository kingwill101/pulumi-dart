// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// ARN of the policy.
  final String? arn,

  /// Number of entities (users, groups, and roles) that the policy is attached to.
  final int? attachmentCount,

  /// Description of the policy.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Path to the policy.
  final String? path,
  final String? pathPrefix,

  /// Policy document of the policy.
  final String? policy,

  /// Policy's ID.
  final String? policyId,

  /// Key-value mapping of tags for the IAM Policy.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachmentCount': ?attachmentCount,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'path': ?path,
      'pathPrefix': ?pathPrefix,
      'policy': ?policy,
      'policyId': ?policyId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      attachmentCount: pulumi.decodeOptional(
        map['attachmentCount'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      pathPrefix: pulumi.decodeOptional(map['pathPrefix'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
