// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_fis_target_account_configuration_target_account_configuration_args_doc}
/// The set of arguments for TargetAccountConfiguration.
/// {@endtemplate}
/// {@macro pulumi_fis_target_account_configuration_target_account_configuration_args_doc}
class const TargetAccountConfigurationArgs({
  /// Account ID of the target account.
  required final pulumi.Input<String> accountId,

  /// Description of the target account.
  final pulumi.Input<String?>? description,

  /// Experiment Template ID.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> experimentTemplateId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM Role for the target account.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'experimentTemplateId': experimentTemplateId,
      'region': ?region,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      experimentTemplateId: pulumi.decodeInput(
        map['experimentTemplateId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
