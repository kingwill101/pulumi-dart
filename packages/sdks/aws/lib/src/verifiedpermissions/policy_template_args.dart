// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_verifiedpermissions_policy_template_policy_template_args_doc}
/// The set of arguments for PolicyTemplate.
/// {@endtemplate}
/// {@macro pulumi_verifiedpermissions_policy_template_policy_template_args_doc}
class const PolicyTemplateArgs({
  /// Provides a description for the policy template.
  final pulumi.Input<String?>? description,

  /// ID of the Policy Store.
  required final pulumi.Input<String> policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Content of the statement, written in Cedar policy language.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'policyStoreId': policyStoreId,
      'region': ?region,
      'statement': statement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      policyStoreId: pulumi.decodeInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statement: pulumi.decodeInput(map['statement'], pulumi.decodeString),
    );
  }
}
