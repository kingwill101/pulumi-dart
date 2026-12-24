// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_api_gateway_api_gateway_tool_configuration_tool_filter.dart';
import 'agentcore_gateway_target_target_configuration_mcp_api_gateway_api_gateway_tool_configuration_tool_override.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfiguration({
  /// Repeatable block of path and method patterns to expose as tools. See `toolFilter` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolFilter
    >?
  >?
  toolFilters,

  /// Repeatable block of explicit tool definitions with optional custom names and descriptions. See `toolOverride` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolOverride
    >?
  >?
  toolOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'toolFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolFilter
            >,
            List<Map<String, dynamic>>
          >(
            toolFilters,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolOverride
            >,
            List<Map<String, dynamic>>
          >(
            toolOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolFilters: pulumi.decodeOptionalInput(
        map['toolFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolFilter
              .fromMap,
        ),
      ),
      toolOverrides: pulumi.decodeOptionalInput(
        map['toolOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolOverride
              .fromMap,
        ),
      ),
    );
  }
}
