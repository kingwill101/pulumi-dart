// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation_agent_response_chunk_agent_transfer.dart';
import 'evaluation_scenario_scenario_expectation_agent_response_chunk_blob.dart';
import 'evaluation_scenario_scenario_expectation_agent_response_chunk_image.dart';
import 'evaluation_scenario_scenario_expectation_agent_response_chunk_tool_call.dart';
import 'evaluation_scenario_scenario_expectation_agent_response_chunk_tool_response.dart';

class const EvaluationScenarioScenarioExpectationAgentResponseChunk({
  /// Represents an event indicating the transfer of a conversation to a different agent.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkAgentTransfer?
  >?
  agentTransfer,

  /// Represents a blob input or output in the conversation.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkBlob?
  >?
  blob,

  /// Represents an image input or output in the conversation.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkImage?
  >?
  image,

  /// Text data.
  final pulumi.Input<String?>? text,

  /// Request for the client or the agent to execute the specified tool.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkToolCall?
  >?
  toolCall,

  /// The execution result of a specific tool from the client or the agent.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponse?
  >?
  toolResponse,

  /// Updated variables in JSON object format.
  final pulumi.Input<Map<String, String>?>? updatedVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkAgentTransfer,
            Map<String, dynamic>
          >(agentTransfer, (value) => value.toMap()),
      'blob':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkBlob,
            Map<String, dynamic>
          >(blob, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'text': ?text,
      'toolCall':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkToolCall,
            Map<String, dynamic>
          >(toolCall, (value) => value.toMap()),
      'toolResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponse,
            Map<String, dynamic>
          >(toolResponse, (value) => value.toMap()),
      'updatedVariables': ?updatedVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentTransfer: pulumi.decodeOptionalObjectInput(
        map['agentTransfer'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkAgentTransfer
            .fromMap,
      ),
      blob: pulumi.decodeOptionalObjectInput(
        map['blob'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkBlob.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkImage.fromMap,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      toolCall: pulumi.decodeOptionalObjectInput(
        map['toolCall'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkToolCall.fromMap,
      ),
      toolResponse: pulumi.decodeOptionalObjectInput(
        map['toolResponse'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponse
            .fromMap,
      ),
      updatedVariables: pulumi.decodeOptionalInput(
        map['updatedVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
