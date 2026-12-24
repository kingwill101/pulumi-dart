// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_tool_config_agentcore_browser.dart';
import 'agentcore_harness_tool_config_agentcore_code_interpreter.dart';
import 'agentcore_harness_tool_config_agentcore_gateway.dart';
import 'agentcore_harness_tool_config_inline_function.dart';
import 'agentcore_harness_tool_config_remote_mcp.dart';

class const AgentcoreHarnessToolConfig({
  /// AgentCore browser configuration. See `agentcoreBrowser` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigAgentcoreBrowser?>?
  agentcoreBrowser,

  /// AgentCore code interpreter configuration. See `agentcoreCodeInterpreter` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigAgentcoreCodeInterpreter?>?
  agentcoreCodeInterpreter,

  /// AgentCore gateway configuration. See `agentcoreGateway` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigAgentcoreGateway?>?
  agentcoreGateway,

  /// Inline function configuration. See `inlineFunction` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigInlineFunction?>? inlineFunction,

  /// Remote MCP server configuration. See `remoteMcp` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigRemoteMcp?>? remoteMcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreBrowser':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigAgentcoreBrowser,
            Map<String, dynamic>
          >(agentcoreBrowser, (value) => value.toMap()),
      'agentcoreCodeInterpreter':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigAgentcoreCodeInterpreter,
            Map<String, dynamic>
          >(agentcoreCodeInterpreter, (value) => value.toMap()),
      'agentcoreGateway':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigAgentcoreGateway,
            Map<String, dynamic>
          >(agentcoreGateway, (value) => value.toMap()),
      'inlineFunction':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigInlineFunction,
            Map<String, dynamic>
          >(inlineFunction, (value) => value.toMap()),
      'remoteMcp':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigRemoteMcp,
            Map<String, dynamic>
          >(remoteMcp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreBrowser: pulumi.decodeOptionalObjectInput(
        map['agentcoreBrowser'],
        AgentcoreHarnessToolConfigAgentcoreBrowser.fromMap,
      ),
      agentcoreCodeInterpreter: pulumi.decodeOptionalObjectInput(
        map['agentcoreCodeInterpreter'],
        AgentcoreHarnessToolConfigAgentcoreCodeInterpreter.fromMap,
      ),
      agentcoreGateway: pulumi.decodeOptionalObjectInput(
        map['agentcoreGateway'],
        AgentcoreHarnessToolConfigAgentcoreGateway.fromMap,
      ),
      inlineFunction: pulumi.decodeOptionalObjectInput(
        map['inlineFunction'],
        AgentcoreHarnessToolConfigInlineFunction.fromMap,
      ),
      remoteMcp: pulumi.decodeOptionalObjectInput(
        map['remoteMcp'],
        AgentcoreHarnessToolConfigRemoteMcp.fromMap,
      ),
    );
  }
}
