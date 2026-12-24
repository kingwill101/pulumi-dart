// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailSensitiveInformationPolicyConfigRegexesConfig({
  /// Options for sensitive information action. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  required final pulumi.Input<String> action,

  /// Regex description.
  final pulumi.Input<String?>? description,

  /// Action to take when harmful content is detected in the input. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  final pulumi.Input<String?>? inputAction,

  /// Whether to enable guardrail evaluation on the input. When disabled, you aren't charged for the evaluation.
  final pulumi.Input<bool?>? inputEnabled,

  /// Regex name.
  required final pulumi.Input<String> name,

  /// Action to take when harmful content is detected in the output. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  final pulumi.Input<String?>? outputAction,

  /// Whether to enable guardrail evaluation on the output. When disabled, you aren't charged for the evaluation.
  final pulumi.Input<bool?>? outputEnabled,

  /// Regex pattern.
  required final pulumi.Input<String> pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'inputAction': ?inputAction,
      'inputEnabled': ?inputEnabled,
      'name': name,
      'outputAction': ?outputAction,
      'outputEnabled': ?outputEnabled,
      'pattern': pattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputAction: pulumi.decodeOptionalInput(
        map['inputAction'],
        pulumi.decodeString,
      ),
      inputEnabled: pulumi.decodeOptionalInput(
        map['inputEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputAction: pulumi.decodeOptionalInput(
        map['outputAction'],
        pulumi.decodeString,
      ),
      outputEnabled: pulumi.decodeOptionalInput(
        map['outputEnabled'],
        pulumi.decodeBool,
      ),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
    );
  }
}
