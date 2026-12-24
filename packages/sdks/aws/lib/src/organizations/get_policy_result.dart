// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// ARN of the policy.
  final String? arn,

  /// Whether the policy is an AWS managed policy.
  final bool? awsManaged,

  /// Text content of the policy.
  final String? content,

  /// Description of the policy.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Friendly name of the policy.
  final String? name,
  final String? policyId,

  /// Type of policy. Values can be `AISERVICES_OPT_OUT_POLICY | BACKUP_POLICY | CHATBOT_POLICY | DECLARATIVE_POLICY_EC2 | RESOURCE_CONTROL_POLICY | SERVICE_CONTROL_POLICY | TAG_POLICY`
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsManaged': ?awsManaged,
      'content': ?content,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'policyId': ?policyId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsManaged: pulumi.decodeOptional(map['awsManaged'], pulumi.decodeBool),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
