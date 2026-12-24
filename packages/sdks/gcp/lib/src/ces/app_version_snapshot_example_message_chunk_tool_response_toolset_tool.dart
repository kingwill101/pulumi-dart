// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotExampleMessageChunkToolResponseToolsetTool({
  /// (Output)
  /// The tool ID to filter the tools to retrieve the schema for.
  final pulumi.Input<String?>? toolId,

  /// (Output)
  /// The resource name of the Toolset from which this tool is derived.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? toolset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'toolId': ?toolId, 'toolset': ?toolset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolId: pulumi.decodeOptionalInput(map['toolId'], pulumi.decodeString),
      toolset: pulumi.decodeOptionalInput(map['toolset'], pulumi.decodeString),
    );
  }
}
