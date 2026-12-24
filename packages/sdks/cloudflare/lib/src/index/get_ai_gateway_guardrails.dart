// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_guardrails_prompt.dart';
import 'get_ai_gateway_guardrails_response.dart';

class const GetAiGatewayGuardrails({
  required final pulumi.Input<GetAiGatewayGuardrailsPrompt> prompt,
  required final pulumi.Input<GetAiGatewayGuardrailsResponse> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt':
          pulumi.Input.mapInputValue<
            GetAiGatewayGuardrailsPrompt,
            Map<String, dynamic>
          >(prompt, (value) => value.toMap()),
      'response':
          pulumi.Input.mapInputValue<
            GetAiGatewayGuardrailsResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prompt: pulumi.decodeObjectInput(
        map['prompt'],
        GetAiGatewayGuardrailsPrompt.fromMap,
      ),
      response: pulumi.decodeObjectInput(
        map['response'],
        GetAiGatewayGuardrailsResponse.fromMap,
      ),
    );
  }
}
