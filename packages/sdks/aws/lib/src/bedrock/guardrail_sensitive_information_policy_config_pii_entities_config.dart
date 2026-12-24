// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailSensitiveInformationPolicyConfigPiiEntitiesConfig({
  /// Options for sensitive information action. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  required final pulumi.Input<String> action,

  /// Action to take when harmful content is detected in the input. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  final pulumi.Input<String?>? inputAction,

  /// Whether to enable guardrail evaluation on the input. When disabled, you aren't charged for the evaluation.
  final pulumi.Input<bool?>? inputEnabled,

  /// Action to take when harmful content is detected in the output. Valid values: `BLOCK`, `ANONYMIZE`, `NONE`.
  final pulumi.Input<String?>? outputAction,

  /// Whether to enable guardrail evaluation on the output. When disabled, you aren't charged for the evaluation.
  final pulumi.Input<bool?>? outputEnabled,

  /// Currently supported PII entities.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'inputAction': ?inputAction,
      'inputEnabled': ?inputEnabled,
      'outputAction': ?outputAction,
      'outputEnabled': ?outputEnabled,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      inputAction: pulumi.decodeOptionalInput(
        map['inputAction'],
        pulumi.decodeString,
      ),
      inputEnabled: pulumi.decodeOptionalInput(
        map['inputEnabled'],
        pulumi.decodeBool,
      ),
      outputAction: pulumi.decodeOptionalInput(
        map['outputAction'],
        pulumi.decodeString,
      ),
      outputEnabled: pulumi.decodeOptionalInput(
        map['outputEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
