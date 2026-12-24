// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_protocol_configuration_mcp.dart';

class const AgentcoreGatewayProtocolConfiguration({
  /// Model Context Protocol (MCP) configuration block. See `mcp` below.
  final pulumi.Input<AgentcoreGatewayProtocolConfigurationMcp?>? mcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mcp':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayProtocolConfigurationMcp,
            Map<String, dynamic>
          >(mcp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mcp: pulumi.decodeOptionalObjectInput(
        map['mcp'],
        AgentcoreGatewayProtocolConfigurationMcp.fromMap,
      ),
    );
  }
}
