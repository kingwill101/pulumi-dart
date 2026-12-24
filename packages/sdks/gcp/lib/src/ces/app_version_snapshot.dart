// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_agent.dart';
import 'app_version_snapshot_app.dart';
import 'app_version_snapshot_example.dart';
import 'app_version_snapshot_guardrail.dart';
import 'app_version_snapshot_tool.dart';
import 'app_version_snapshot_toolset.dart';

class const AppVersionSnapshot({
  /// (Output)
  /// List of agents in the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAgent>?>? agents,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<List<AppVersionSnapshotApp>?>? apps,

  /// (Output)
  /// List of examples in the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotExample>?>? examples,

  /// (Output)
  /// List of guardrails for the app.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/guardrails/{guardrail}`
  final pulumi.Input<List<AppVersionSnapshotGuardrail>?>? guardrails,

  /// (Output)
  /// List of available tools for the agent.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/tools/{tool}`
  final pulumi.Input<List<AppVersionSnapshotTool>?>? tools,

  /// (Output)
  /// List of toolsets for the agent.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolset>?>? toolsets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAgent>,
            List<Map<String, dynamic>>
          >(
            agents,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apps':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotApp>,
            List<Map<String, dynamic>>
          >(
            apps,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotApp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'examples':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotExample>,
            List<Map<String, dynamic>>
          >(
            examples,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guardrails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrail>,
            List<Map<String, dynamic>>
          >(
            guardrails,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tools':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotTool>,
            List<Map<String, dynamic>>
          >(
            tools,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolsets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolset>,
            List<Map<String, dynamic>>
          >(
            toolsets,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptionalInput(
        map['agents'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotAgent.fromMap),
      ),
      apps: pulumi.decodeOptionalInput(
        map['apps'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotApp.fromMap),
      ),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotExample.fromMap),
      ),
      guardrails: pulumi.decodeOptionalInput(
        map['guardrails'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotGuardrail.fromMap),
      ),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotTool.fromMap),
      ),
      toolsets: pulumi.decodeOptionalInput(
        map['toolsets'],
        (value) =>
            pulumi.decodeObjectList(value, AppVersionSnapshotToolset.fromMap),
      ),
    );
  }
}
