// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_policy_configuration_policy.dart';

/// Input properties used for looking up and filtering ConfigurationPolicy resources.
class const ConfigurationPolicyState({
  final pulumi.Input<String?>? arn,

  /// Defines how Security Hub is configured. See below.
  final pulumi.Input<ConfigurationPolicyConfigurationPolicy?>?
  configurationPolicy,

  /// The description of the configuration policy.
  final pulumi.Input<String?>? description,

  /// The name of the configuration policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationPolicyConfigurationPolicy,
            Map<String, dynamic>
          >(configurationPolicy, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configurationPolicy: pulumi.decodeOptionalObjectInput(
        map['configurationPolicy'],
        ConfigurationPolicyConfigurationPolicy.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
