// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_example_message_chunk_agent_transfer.dart';
import 'app_version_snapshot_example_message_chunk_image.dart';
import 'app_version_snapshot_example_message_chunk_tool_call.dart';
import 'app_version_snapshot_example_message_chunk_tool_response.dart';

class const AppVersionSnapshotExampleMessageChunk({
  /// (Output)
  /// Represents an event indicating the transfer of a conversation to a different
  /// agent.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExampleMessageChunkAgentTransfer>?>?
  agentTransfers,

  /// (Output)
  /// Represents an image input or output in the conversation.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExampleMessageChunkImage>?>? images,

  /// (Output)
  /// Text for the agent to respond with.
  final pulumi.Input<String?>? text,

  /// (Output)
  /// Request for the client or the agent to execute the specified tool.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExampleMessageChunkToolCall>?>?
  toolCalls,

  /// (Output)
  /// The execution result of a specific tool from the client or the agent.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExampleMessageChunkToolResponse>?>?
  toolResponses,

  /// (Output)
  /// A struct represents variables that were updated in the conversation,
  /// keyed by variable names.
  final pulumi.Input<String?>? updatedVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentTransfers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkAgentTransfer>,
            List<Map<String, dynamic>>
          >(
            agentTransfers,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkAgentTransfer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'images':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkImage>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': ?text,
      'toolCalls':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkToolCall>,
            List<Map<String, dynamic>>
          >(
            toolCalls,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkToolCall,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkToolResponse>,
            List<Map<String, dynamic>>
          >(
            toolResponses,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkToolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedVariables': ?updatedVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentTransfers: pulumi.decodeOptionalInput(
        map['agentTransfers'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkAgentTransfer.fromMap,
        ),
      ),
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkImage.fromMap,
        ),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      toolCalls: pulumi.decodeOptionalInput(
        map['toolCalls'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkToolCall.fromMap,
        ),
      ),
      toolResponses: pulumi.decodeOptionalInput(
        map['toolResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkToolResponse.fromMap,
        ),
      ),
      updatedVariables: pulumi.decodeOptionalInput(
        map['updatedVariables'],
        pulumi.decodeString,
      ),
    );
  }
}
