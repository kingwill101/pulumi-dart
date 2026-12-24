// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_tool_config.dart';

class const AgentcoreHarnessTool({
  /// Tool-specific configuration. See `tool.config` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfig?>? config,

  /// Name of the tool.
  final pulumi.Input<String?>? name,

  /// Type of tool. Valid values: `remoteMcp`, `agentcoreBrowser`, `agentcoreGateway`, `inlineFunction`, `agentcoreCodeInterpreter`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': ?name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        AgentcoreHarnessToolConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
