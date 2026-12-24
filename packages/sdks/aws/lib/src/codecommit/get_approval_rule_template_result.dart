// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApprovalRuleTemplate.
class const GetApprovalRuleTemplateResult({
  /// The ID of the approval rule template.
  final String? approvalRuleTemplateId,

  /// Content of the approval rule template.
  final String? content,

  /// Date the approval rule template was created, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? creationDate,

  /// Description of the approval rule template.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date the approval rule template was most recently changed, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? lastModifiedDate,

  /// ARN of the user who made the most recent changes to the approval rule template.
  final String? lastModifiedUser,
  final String? name,
  final String? region,

  /// SHA-256 hash signature for the content of the approval rule template.
  final String? ruleContentSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRuleTemplateId': ?approvalRuleTemplateId,
      'content': ?content,
      'creationDate': ?creationDate,
      'description': ?description,
      'id': ?id,
      'lastModifiedDate': ?lastModifiedDate,
      'lastModifiedUser': ?lastModifiedUser,
      'name': ?name,
      'region': ?region,
      'ruleContentSha256': ?ruleContentSha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRuleTemplateId: pulumi.decodeOptional(
        map['approvalRuleTemplateId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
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
      lastModifiedUser: pulumi.decodeOptional(
        map['lastModifiedUser'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      ruleContentSha256: pulumi.decodeOptional(
        map['ruleContentSha256'],
        pulumi.decodeString,
      ),
    );
  }
}
