// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_inference_connector_source.dart';

class const AgentcoreGatewayTargetTargetConfigurationInferenceConnector({
  /// Source configuration identifying which connector to use. See `target_configuration.mcp.connector.source` Block below.
  required final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationInferenceConnectorSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          pulumi.Input.mapInputValue<
            AgentcoreGatewayTargetTargetConfigurationInferenceConnectorSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeObjectInput(
        map['source'],
        AgentcoreGatewayTargetTargetConfigurationInferenceConnectorSource
            .fromMap,
      ),
    );
  }
}
