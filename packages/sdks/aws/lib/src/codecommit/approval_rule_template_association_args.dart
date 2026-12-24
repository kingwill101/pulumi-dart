// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codecommit_approval_rule_template_association_approval_rule_template_association_args_doc}
/// The set of arguments for ApprovalRuleTemplateAssociation.
/// {@endtemplate}
/// {@macro pulumi_codecommit_approval_rule_template_association_approval_rule_template_association_args_doc}
class const ApprovalRuleTemplateAssociationArgs({
  /// The name for the approval rule template.
  required final pulumi.Input<String> approvalRuleTemplateName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the repository that you want to associate with the template.
  required final pulumi.Input<String> repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRuleTemplateName': approvalRuleTemplateName,
      'region': ?region,
      'repositoryName': repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRuleTemplateName: pulumi.decodeInput(
        map['approvalRuleTemplateName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
