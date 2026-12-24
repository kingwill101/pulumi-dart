// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cfg_organization_managed_rule_organization_managed_rule_args_doc}
/// The set of arguments for OrganizationManagedRule.
/// {@endtemplate}
/// {@macro pulumi_cfg_organization_managed_rule_organization_managed_rule_args_doc}
class const OrganizationManagedRuleArgs({
  /// Description of the rule
  final pulumi.Input<String?>? description,

  /// List of AWS account identifiers to exclude from the rule
  final pulumi.Input<List<String>?>? excludedAccounts,

  /// A string in JSON format that is passed to the AWS Config Rule Lambda Function
  final pulumi.Input<String?>? inputParameters,

  /// The maximum frequency with which AWS Config runs evaluations for a rule, if the rule is triggered at a periodic frequency. Defaults to `TwentyFour_Hours` for periodic frequency triggered rules. Valid values: `One_Hour`, `Three_Hours`, `Six_Hours`, `Twelve_Hours`, or `TwentyFour_Hours`.
  final pulumi.Input<String?>? maximumExecutionFrequency,

  /// The name of the rule
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the AWS resource to evaluate
  final pulumi.Input<String?>? resourceIdScope,

  /// List of types of AWS resources to evaluate
  final pulumi.Input<List<String>?>? resourceTypesScopes,

  /// Identifier of an available AWS Config Managed Rule to call. For available values, see the [List of AWS Config Managed Rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html) documentation
  required final pulumi.Input<String> ruleIdentifier,

  /// Tag key of AWS resources to evaluate
  final pulumi.Input<String?>? tagKeyScope,

  /// Tag value of AWS resources to evaluate
  final pulumi.Input<String?>? tagValueScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'excludedAccounts': ?excludedAccounts,
      'inputParameters': ?inputParameters,
      'maximumExecutionFrequency': ?maximumExecutionFrequency,
      'name': ?name,
      'region': ?region,
      'resourceIdScope': ?resourceIdScope,
      'resourceTypesScopes': ?resourceTypesScopes,
      'ruleIdentifier': ruleIdentifier,
      'tagKeyScope': ?tagKeyScope,
      'tagValueScope': ?tagValueScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludedAccounts: pulumi.decodeOptionalInput(
        map['excludedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputParameters: pulumi.decodeOptionalInput(
        map['inputParameters'],
        pulumi.decodeString,
      ),
      maximumExecutionFrequency: pulumi.decodeOptionalInput(
        map['maximumExecutionFrequency'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceIdScope: pulumi.decodeOptionalInput(
        map['resourceIdScope'],
        pulumi.decodeString,
      ),
      resourceTypesScopes: pulumi.decodeOptionalInput(
        map['resourceTypesScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ruleIdentifier: pulumi.decodeInput(
        map['ruleIdentifier'],
        pulumi.decodeString,
      ),
      tagKeyScope: pulumi.decodeOptionalInput(
        map['tagKeyScope'],
        pulumi.decodeString,
      ),
      tagValueScope: pulumi.decodeOptionalInput(
        map['tagValueScope'],
        pulumi.decodeString,
      ),
    );
  }
}
