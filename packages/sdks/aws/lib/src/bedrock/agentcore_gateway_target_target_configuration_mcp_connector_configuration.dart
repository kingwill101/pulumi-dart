// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_connector_configuration_parameter_override.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfiguration({
  /// Agent-facing description override for this tool.
  final pulumi.Input<String?>? description,

  /// Tool or operation name (for example, `retrieve` or `webSearch`).
  required final pulumi.Input<String> name,

  /// Parameter overrides to control parameter visibility and descriptions. See `parameterOverride` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfigurationParameterOverride
    >?
  >?
  parameterOverrides,

  /// JSON-encoded parameters to set as fixed or default values when provisioning this tool. Free-form JSON whose schema is defined by the connector.
  final pulumi.Input<String?>? parameterValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'parameterOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfigurationParameterOverride
            >,
            List<Map<String, dynamic>>
          >(
            parameterOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfigurationParameterOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameterValues': ?parameterValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterOverrides: pulumi.decodeOptionalInput(
        map['parameterOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfigurationParameterOverride
              .fromMap,
        ),
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
    );
  }
}
