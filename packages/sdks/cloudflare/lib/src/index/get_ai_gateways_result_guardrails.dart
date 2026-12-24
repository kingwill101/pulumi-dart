// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateways_result_guardrails_prompt.dart';
import 'get_ai_gateways_result_guardrails_response.dart';

class const GetAiGatewaysResultGuardrails({
  required final pulumi.Input<GetAiGatewaysResultGuardrailsPrompt> prompt,
  required final pulumi.Input<GetAiGatewaysResultGuardrailsResponse> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultGuardrailsPrompt,
            Map<String, dynamic>
          >(prompt, (value) => value.toMap()),
      'response':
          pulumi.Input.mapInputValue<
            GetAiGatewaysResultGuardrailsResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prompt: pulumi.decodeObjectInput(
        map['prompt'],
        GetAiGatewaysResultGuardrailsPrompt.fromMap,
      ),
      response: pulumi.decodeObjectInput(
        map['response'],
        GetAiGatewaysResultGuardrailsResponse.fromMap,
      ),
    );
  }
}
