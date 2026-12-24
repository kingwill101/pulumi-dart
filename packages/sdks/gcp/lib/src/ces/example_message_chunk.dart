// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'example_message_chunk_agent_transfer.dart';
import 'example_message_chunk_blob.dart';
import 'example_message_chunk_image.dart';
import 'example_message_chunk_tool_call.dart';
import 'example_message_chunk_tool_response.dart';

class const ExampleMessageChunk({
  /// Represents an event indicating the transfer of a conversation to a different
  /// agent.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkAgentTransfer?>? agentTransfer,

  /// Represents a blob input or output in the conversation.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkBlob?>? blob,

  /// Represents an image input or output in the conversation.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkImage?>? image,

  /// Text data.
  final pulumi.Input<String?>? text,

  /// Request for the client or the agent to execute the specified tool.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkToolCall?>? toolCall,

  /// The execution result of a specific tool from the client or the agent.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkToolResponse?>? toolResponse,

  /// A struct represents variables that were updated in the conversation,
  /// keyed by variable names.
  final pulumi.Input<String?>? updatedVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkAgentTransfer,
            Map<String, dynamic>
          >(agentTransfer, (value) => value.toMap()),
      'blob':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkBlob,
            Map<String, dynamic>
          >(blob, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'text': ?text,
      'toolCall':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkToolCall,
            Map<String, dynamic>
          >(toolCall, (value) => value.toMap()),
      'toolResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkToolResponse,
            Map<String, dynamic>
          >(toolResponse, (value) => value.toMap()),
      'updatedVariables': ?updatedVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentTransfer: pulumi.decodeOptionalObjectInput(
        map['agentTransfer'],
        ExampleMessageChunkAgentTransfer.fromMap,
      ),
      blob: pulumi.decodeOptionalObjectInput(
        map['blob'],
        ExampleMessageChunkBlob.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ExampleMessageChunkImage.fromMap,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      toolCall: pulumi.decodeOptionalObjectInput(
        map['toolCall'],
        ExampleMessageChunkToolCall.fromMap,
      ),
      toolResponse: pulumi.decodeOptionalObjectInput(
        map['toolResponse'],
        ExampleMessageChunkToolResponse.fromMap,
      ),
      updatedVariables: pulumi.decodeOptionalInput(
        map['updatedVariables'],
        pulumi.decodeString,
      ),
    );
  }
}
