// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_mcp_server_mcp_tool_schema.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpMcpServer({
  /// Endpoint for the MCP server target configuration.
  required final pulumi.Input<String> endpoint,

  /// Listing mode for the MCP server target. Valid values are `DEFAULT` and `DYNAMIC`. MCP resources for `DEFAULT` targets are cached at the control plane for faster access, while resources for `DYNAMIC` targets are retrieved dynamically when listing tools.
  final pulumi.Input<String?>? listingMode,

  /// Tool schema configuration for the MCP server target. When set, dynamic tool discovery and synchronization are disabled. See `mcpToolSchema` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchema?
  >?
  mcpToolSchema,

  /// Priority for resolving MCP server targets with shared resource URIs. Lower values take precedence. Defaults to `1000` when not set.
  final pulumi.Input<int?>? resourcePriority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'listingMode': ?listingMode,
      'mcpToolSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchema,
            Map<String, dynamic>
          >(mcpToolSchema, (value) => value.toMap()),
      'resourcePriority': ?resourcePriority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      listingMode: pulumi.decodeOptionalInput(
        map['listingMode'],
        pulumi.decodeString,
      ),
      mcpToolSchema: pulumi.decodeOptionalObjectInput(
        map['mcpToolSchema'],
        AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchema
            .fromMap,
      ),
      resourcePriority: pulumi.decodeOptionalInput(
        map['resourcePriority'],
        pulumi.decodeInt,
      ),
    );
  }
}
