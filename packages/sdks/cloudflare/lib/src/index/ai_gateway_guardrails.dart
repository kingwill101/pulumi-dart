// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_guardrails_prompt.dart';
import 'ai_gateway_guardrails_response.dart';

class const AiGatewayGuardrails({
  required final pulumi.Input<AiGatewayGuardrailsPrompt> prompt,
  required final pulumi.Input<AiGatewayGuardrailsResponse> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt':
          pulumi.Input.mapInputValue<
            AiGatewayGuardrailsPrompt,
            Map<String, dynamic>
          >(prompt, (value) => value.toMap()),
      'response':
          pulumi.Input.mapInputValue<
            AiGatewayGuardrailsResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prompt: pulumi.decodeObjectInput(
        map['prompt'],
        AiGatewayGuardrailsPrompt.fromMap,
      ),
      response: pulumi.decodeObjectInput(
        map['response'],
        AiGatewayGuardrailsResponse.fromMap,
      ),
    );
  }
}
