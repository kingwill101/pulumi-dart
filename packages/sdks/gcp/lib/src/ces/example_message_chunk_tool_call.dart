// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'example_message_chunk_tool_call_toolset_tool.dart';

class const ExampleMessageChunkToolCall({
  /// The input parameters and values for the tool in JSON object format.
  final pulumi.Input<String?>? args,

  /// (Output)
  /// Display name of the tool.
  final pulumi.Input<String?>? displayName,

  /// The unique identifier of the tool call. If populated, the client should
  /// return the execution result with the matching ID in
  /// ToolResponse.
  final pulumi.Input<String?>? id,

  /// The name of the tool to execute.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<String?>? tool,

  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkToolCallToolsetTool?>? toolsetTool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'displayName': ?displayName,
      'id': ?id,
      'tool': ?tool,
      'toolsetTool':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkToolCallToolsetTool,
            Map<String, dynamic>
          >(toolsetTool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(map['args'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolsetTool: pulumi.decodeOptionalObjectInput(
        map['toolsetTool'],
        ExampleMessageChunkToolCallToolsetTool.fromMap,
      ),
    );
  }
}
