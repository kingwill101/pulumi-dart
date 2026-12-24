// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codecommit_approval_rule_template_approval_rule_template_args_doc}
/// The set of arguments for ApprovalRuleTemplate.
/// {@endtemplate}
/// {@macro pulumi_codecommit_approval_rule_template_approval_rule_template_args_doc}
class const ApprovalRuleTemplateArgs({
  /// The content of the approval rule template. Maximum of 3000 characters.
  required final pulumi.Input<String> content,

  /// The description of the approval rule template. Maximum of 1000 characters.
  final pulumi.Input<String?>? description,

  /// The name for the approval rule template. Maximum of 100 characters.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'description': ?description,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
