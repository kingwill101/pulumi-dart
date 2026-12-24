// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_example_message_chunk_tool_response_toolset_tool.dart';

class const AppVersionSnapshotExampleMessageChunkToolResponse({
  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The matching ID of the tool call the response is for.
  final pulumi.Input<String?>? id,

  /// (Output)
  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  final pulumi.Input<String?>? response,

  /// (Output)
  /// The name of the tool to execute.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<String?>? tool,

  /// (Output)
  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotExampleMessageChunkToolResponseToolsetTool>?
  >?
  toolsetTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'response': ?response,
      'tool': ?tool,
      'toolsetTools':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExampleMessageChunkToolResponseToolsetTool>,
            List<Map<String, dynamic>>
          >(
            toolsetTools,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExampleMessageChunkToolResponseToolsetTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      response: pulumi.decodeOptionalInput(
        map['response'],
        pulumi.decodeString,
      ),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolsetTools: pulumi.decodeOptionalInput(
        map['toolsetTools'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotExampleMessageChunkToolResponseToolsetTool.fromMap,
        ),
      ),
    );
  }
}
