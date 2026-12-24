// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_action_respond_immediately_response.dart';

class const GuardrailActionRespondImmediately({
  /// The canned responses for the agent to choose from. The response is chosen
  /// randomly.
  /// Structure is documented below.
  required final pulumi.Input<List<GuardrailActionRespondImmediatelyResponse>>
  responses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'responses':
          pulumi.Input.mapInputValue<
            List<GuardrailActionRespondImmediatelyResponse>,
            List<Map<String, dynamic>>
          >(
            responses,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailActionRespondImmediatelyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responses: pulumi.decodeInput(
        map['responses'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailActionRespondImmediatelyResponse.fromMap,
        ),
      ),
    );
  }
}
