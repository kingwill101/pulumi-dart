// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_example_message_chunk_tool_call_toolset_tool.dart';

class const AppVersionSnapshotExampleMessageChunkToolCall({
  /// (Output)
  /// The input parameters and values for the tool in JSON object format.
  final pulumi.Input<String?>? args,

  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The matching ID of the tool call the response is for.
  final pulumi.Input<String?>? id,

  /// (Output)
  /// The name of the tool to execute.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<String?>? tool,

  /// (Output)
  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotExampleMessageChunkToolCallToolsetTool>?
  >?
  toolsetTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'displayName': ?displayName,
      'id': ?id,
      'tool': ?tool,
      'toolsetTools':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkToolCallToolsetTool>,
            List<Map<String, dynamic>>
          >(
            toolsetTools,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkToolCallToolsetTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      toolsetTools: pulumi.decodeOptionalInput(
        map['toolsetTools'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkToolCallToolsetTool.fromMap,
        ),
      ),
    );
  }
}
