// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_connector_configuration.dart';
import 'agentcore_gateway_target_target_configuration_mcp_connector_source.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpConnector({
  /// Per-tool configurations for the connector. See `configuration` Block below.
  required final pulumi.Input<
    List<AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfiguration>
  >
  configurations,

  /// List of tool names to enable from this connector. If omitted, all tools provided by the connector are enabled.
  final pulumi.Input<List<String>?>? enableds,

  /// Source configuration identifying which connector to use. See `target_configuration.mcp.connector.source` Block below.
  required final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpConnectorSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurations':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableds': ?enableds,
      'source':
          pulumi.Input.mapInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpConnectorSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurations: pulumi.decodeInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfiguration
              .fromMap,
        ),
      ),
      enableds: pulumi.decodeOptionalInput(
        map['enableds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        AgentcoreGatewayTargetTargetConfigurationMcpConnectorSource.fromMap,
      ),
    );
  }
}
