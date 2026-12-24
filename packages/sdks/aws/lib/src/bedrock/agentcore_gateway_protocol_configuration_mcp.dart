// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_protocol_configuration_mcp_session_configuration.dart';
import 'agentcore_gateway_protocol_configuration_mcp_streaming_configuration.dart';

class const AgentcoreGatewayProtocolConfigurationMcp({
  /// Instructions for the MCP protocol configuration.
  final pulumi.Input<String?>? instructions,

  /// Search type for MCP. Valid values: `SEMANTIC`.
  final pulumi.Input<String?>? searchType,

  /// Configuration block for session settings of the MCP gateway. See `sessionConfiguration` below.
  final pulumi.Input<
    AgentcoreGatewayProtocolConfigurationMcpSessionConfiguration?
  >?
  sessionConfiguration,

  /// Configuration block for streaming settings of the MCP gateway. See `streamingConfiguration` below.
  final pulumi.Input<
    AgentcoreGatewayProtocolConfigurationMcpStreamingConfiguration?
  >?
  streamingConfiguration,

  /// Set of supported MCP protocol versions.
  final pulumi.Input<List<String>?>? supportedVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instructions': ?instructions,
      'searchType': ?searchType,
      'sessionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayProtocolConfigurationMcpSessionConfiguration,
            Map<String, dynamic>
          >(sessionConfiguration, (value) => value.toMap()),
      'streamingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayProtocolConfigurationMcpStreamingConfiguration,
            Map<String, dynamic>
          >(streamingConfiguration, (value) => value.toMap()),
      'supportedVersions': ?supportedVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        pulumi.decodeString,
      ),
      searchType: pulumi.decodeOptionalInput(
        map['searchType'],
        pulumi.decodeString,
      ),
      sessionConfiguration: pulumi.decodeOptionalObjectInput(
        map['sessionConfiguration'],
        AgentcoreGatewayProtocolConfigurationMcpSessionConfiguration.fromMap,
      ),
      streamingConfiguration: pulumi.decodeOptionalObjectInput(
        map['streamingConfiguration'],
        AgentcoreGatewayProtocolConfigurationMcpStreamingConfiguration.fromMap,
      ),
      supportedVersions: pulumi.decodeOptionalInput(
        map['supportedVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
