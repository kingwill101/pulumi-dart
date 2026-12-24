// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'example_message_chunk_tool_response_toolset_tool.dart';

class const ExampleMessageChunkToolResponse({
  /// (Output)
  /// Display name of the tool.
  final pulumi.Input<String?>? displayName,

  /// The matching ID of the tool call the response is for.
  final pulumi.Input<String?>? id,

  /// The tool execution result in JSON object format.
  /// Use "output" key to specify tool response and "error" key to specify
  /// error details (if any). If "output" and "error" keys are not specified,
  /// then whole "response" is treated as tool execution result.
  required final pulumi.Input<String> response,

  /// The name of the tool to execute.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<String?>? tool,

  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<ExampleMessageChunkToolResponseToolsetTool?>? toolsetTool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'response': response,
      'tool': ?tool,
      'toolsetTool':
          ?pulumi.Input.mapOptionalInputValue<
            ExampleMessageChunkToolResponseToolsetTool,
            Map<String, dynamic>
          >(toolsetTool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      response: pulumi.decodeInput(map['response'], pulumi.decodeString),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolsetTool: pulumi.decodeOptionalObjectInput(
        map['toolsetTool'],
        ExampleMessageChunkToolResponseToolsetTool.fromMap,
      ),
    );
  }
}
