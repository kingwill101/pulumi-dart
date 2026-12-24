// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_request_candidate_response_error.dart';

class const AiEvaluationItemEvaluationRequestCandidateResponse({
  /// Represents the complete execution trace of a multi-turn conversation,
  /// which can involve single or multiple agents, as a JSON string. This
  /// field is used to provide the full output of an agent's run, including
  /// all turns and events, for direct evaluation.
  /// At most one of `text`, `value`, or `agentData` can be set.
  final pulumi.Input<String?>? agentData,

  /// The name of the candidate that produced the response.
  required final pulumi.Input<String> candidate,

  /// (Output)
  /// Error while scraping model or agent.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedEvaluationRequestCandidateResponsesError"&gt;&lt;/a&gt;The `error` block contains:
  final pulumi.Input<
    List<AiEvaluationItemEvaluationRequestCandidateResponseError>?
  >?
  errors,

  /// Text response.
  /// At most one of `text`, `value`, or `agentData` can be set.
  final pulumi.Input<String?>? text,

  /// Fields and values that can be used to populate the response template, as a JSON string.
  /// At most one of `text`, `value`, or `agentData` can be set.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentData': ?agentData,
      'candidate': candidate,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEvaluationItemEvaluationRequestCandidateResponseError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AiEvaluationItemEvaluationRequestCandidateResponseError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': ?text,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentData: pulumi.decodeOptionalInput(
        map['agentData'],
        pulumi.decodeString,
      ),
      candidate: pulumi.decodeInput(map['candidate'], pulumi.decodeString),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEvaluationItemEvaluationRequestCandidateResponseError.fromMap,
        ),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
