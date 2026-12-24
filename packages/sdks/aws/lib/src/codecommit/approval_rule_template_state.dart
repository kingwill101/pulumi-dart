// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApprovalRuleTemplate resources.
class const ApprovalRuleTemplateState({
  /// The ID of the approval rule template
  final pulumi.Input<String?>? approvalRuleTemplateId,

  /// The content of the approval rule template. Maximum of 3000 characters.
  final pulumi.Input<String?>? content,

  /// The date the approval rule template was created, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? creationDate,

  /// The description of the approval rule template. Maximum of 1000 characters.
  final pulumi.Input<String?>? description,

  /// The date the approval rule template was most recently changed, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? lastModifiedDate,

  /// ARN of the user who made the most recent changes to the approval rule template.
  final pulumi.Input<String?>? lastModifiedUser,

  /// The name for the approval rule template. Maximum of 100 characters.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The SHA-256 hash signature for the content of the approval rule template.
  final pulumi.Input<String?>? ruleContentSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRuleTemplateId': ?approvalRuleTemplateId,
      'content': ?content,
      'creationDate': ?creationDate,
      'description': ?description,
      'lastModifiedDate': ?lastModifiedDate,
      'lastModifiedUser': ?lastModifiedUser,
      'name': ?name,
      'region': ?region,
      'ruleContentSha256': ?ruleContentSha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRuleTemplateId: pulumi.decodeOptionalInput(
        map['approvalRuleTemplateId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastModifiedDate: pulumi.decodeOptionalInput(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      lastModifiedUser: pulumi.decodeOptionalInput(
        map['lastModifiedUser'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleContentSha256: pulumi.decodeOptionalInput(
        map['ruleContentSha256'],
        pulumi.decodeString,
      ),
    );
  }
}
