// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_qna_intent_configuration_bedrock_model_configuration_guardrail.dart';

class const V2modelsIntentQnaIntentConfigurationBedrockModelConfiguration({
  /// Custom prompt to use for the Bedrock model.
  final pulumi.Input<String?>? customPrompt,

  /// Configuration block for the guardrail to use with the Bedrock model. See `guardrail`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationBedrockModelConfigurationGuardrail?
  >?
  guardrail,

  /// ARN of the Bedrock model to use.
  required final pulumi.Input<String> modelArn,

  /// Whether to enable tracing for the Bedrock model. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? traceStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPrompt': ?customPrompt,
      'guardrail':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationBedrockModelConfigurationGuardrail,
            Map<String, dynamic>
          >(guardrail, (value) => value.toMap()),
      'modelArn': modelArn,
      'traceStatus': ?traceStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPrompt: pulumi.decodeOptionalInput(
        map['customPrompt'],
        pulumi.decodeString,
      ),
      guardrail: pulumi.decodeOptionalObjectInput(
        map['guardrail'],
        V2modelsIntentQnaIntentConfigurationBedrockModelConfigurationGuardrail
            .fromMap,
      ),
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
      traceStatus: pulumi.decodeOptionalInput(
        map['traceStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
