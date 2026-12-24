// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_template_alias_template_alias_args_doc}
/// The set of arguments for TemplateAlias.
/// {@endtemplate}
/// {@macro pulumi_quicksight_template_alias_template_alias_args_doc}
class const TemplateAliasArgs({
  /// Display name of the template alias.
  required final pulumi.Input<String> aliasName,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the template.
  required final pulumi.Input<String> templateId,

  /// Version number of the template.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> templateVersionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasName': aliasName,
      'awsAccountId': ?awsAccountId,
      'region': ?region,
      'templateId': templateId,
      'templateVersionNumber': templateVersionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasName: pulumi.decodeInput(map['aliasName'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      templateVersionNumber: pulumi.decodeInput(
        map['templateVersionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
