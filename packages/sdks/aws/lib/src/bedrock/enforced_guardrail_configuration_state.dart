// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enforced_guardrail_configuration_model_enforcement.dart';
import 'enforced_guardrail_configuration_selective_content_guarding.dart';

/// Input properties used for looking up and filtering EnforcedGuardrailConfiguration resources.
class const EnforcedGuardrailConfigurationState({
  /// Unique ID for the account enforced configuration.
  final pulumi.Input<String?>? configId,

  /// Guardrail ARN.
  final pulumi.Input<String?>? guardrailArn,

  /// Unique ID of the guardrail.
  final pulumi.Input<String?>? guardrailId,

  /// Numerical guardrail version. Must be a published version number (e.g., `1`, `2`). `DRAFT` is not supported.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? guardrailVersion,

  /// Model-specific information for the enforced guardrail configuration. If not present, the configuration is enforced on all models. See `modelEnforcement` Block below.
  final pulumi.Input<EnforcedGuardrailConfigurationModelEnforcement?>?
  modelEnforcement,

  /// Configuration owner type. Value: `ACCOUNT`.
  final pulumi.Input<String?>? owner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Selective content guarding controls for enforced guardrails. See `selectiveContentGuarding` Block below.
  final pulumi.Input<EnforcedGuardrailConfigurationSelectiveContentGuarding?>?
  selectiveContentGuarding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': ?configId,
      'guardrailArn': ?guardrailArn,
      'guardrailId': ?guardrailId,
      'guardrailVersion': ?guardrailVersion,
      'modelEnforcement':
          ?pulumi.Input.mapOptionalInputValue<
            EnforcedGuardrailConfigurationModelEnforcement,
            Map<String, dynamic>
          >(modelEnforcement, (value) => value.toMap()),
      'owner': ?owner,
      'region': ?region,
      'selectiveContentGuarding':
          ?pulumi.Input.mapOptionalInputValue<
            EnforcedGuardrailConfigurationSelectiveContentGuarding,
            Map<String, dynamic>
          >(selectiveContentGuarding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      guardrailArn: pulumi.decodeOptionalInput(
        map['guardrailArn'],
        pulumi.decodeString,
      ),
      guardrailId: pulumi.decodeOptionalInput(
        map['guardrailId'],
        pulumi.decodeString,
      ),
      guardrailVersion: pulumi.decodeOptionalInput(
        map['guardrailVersion'],
        pulumi.decodeString,
      ),
      modelEnforcement: pulumi.decodeOptionalObjectInput(
        map['modelEnforcement'],
        EnforcedGuardrailConfigurationModelEnforcement.fromMap,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selectiveContentGuarding: pulumi.decodeOptionalObjectInput(
        map['selectiveContentGuarding'],
        EnforcedGuardrailConfigurationSelectiveContentGuarding.fromMap,
      ),
    );
  }
}
