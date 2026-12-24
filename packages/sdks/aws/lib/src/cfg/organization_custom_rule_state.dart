// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationCustomRule resources.
class const OrganizationCustomRuleState({
  /// ARN of the rule
  final pulumi.Input<String?>? arn,

  /// Description of the rule
  final pulumi.Input<String?>? description,

  /// List of AWS account identifiers to exclude from the rule
  final pulumi.Input<List<String>?>? excludedAccounts,

  /// A string in JSON format that is passed to the AWS Config Rule Lambda Function
  final pulumi.Input<String?>? inputParameters,

  /// ARN of the rule Lambda Function
  final pulumi.Input<String?>? lambdaFunctionArn,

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

  /// Tag key of AWS resources to evaluate
  final pulumi.Input<String?>? tagKeyScope,

  /// Tag value of AWS resources to evaluate
  final pulumi.Input<String?>? tagValueScope,

  /// List of notification types that trigger AWS Config to run an evaluation for the rule. Valid values: `ConfigurationItemChangeNotification`, `OversizedConfigurationItemChangeNotification`, and `ScheduledNotification`
  final pulumi.Input<List<String>?>? triggerTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'excludedAccounts': ?excludedAccounts,
      'inputParameters': ?inputParameters,
      'lambdaFunctionArn': ?lambdaFunctionArn,
      'maximumExecutionFrequency': ?maximumExecutionFrequency,
      'name': ?name,
      'region': ?region,
      'resourceIdScope': ?resourceIdScope,
      'resourceTypesScopes': ?resourceTypesScopes,
      'tagKeyScope': ?tagKeyScope,
      'tagValueScope': ?tagValueScope,
      'triggerTypes': ?triggerTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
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
      lambdaFunctionArn: pulumi.decodeOptionalInput(
        map['lambdaFunctionArn'],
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
      tagKeyScope: pulumi.decodeOptionalInput(
        map['tagKeyScope'],
        pulumi.decodeString,
      ),
      tagValueScope: pulumi.decodeOptionalInput(
        map['tagValueScope'],
        pulumi.decodeString,
      ),
      triggerTypes: pulumi.decodeOptionalInput(
        map['triggerTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
