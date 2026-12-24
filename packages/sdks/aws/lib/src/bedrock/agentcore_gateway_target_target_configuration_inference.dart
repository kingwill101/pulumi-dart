// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_inference_connector.dart';
import 'agentcore_gateway_target_target_configuration_inference_provider.dart';

class const AgentcoreGatewayTargetTargetConfigurationInference({
  /// Connector-based inference configuration that routes requests to an LLM provider through a built-in connector with predefined provider rules. See `target_configuration.inference.connector` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationInferenceConnector?
  >?
  connector,

  /// Provider-based inference configuration that explicitly defines the endpoint, model mapping, and operations used to route requests to an LLM provider. See `provider` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationInferenceProvider?
  >?
  provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationInferenceConnector,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
      'provider':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationInferenceProvider,
            Map<String, dynamic>
          >(provider, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeOptionalObjectInput(
        map['connector'],
        AgentcoreGatewayTargetTargetConfigurationInferenceConnector.fromMap,
      ),
      provider: pulumi.decodeOptionalObjectInput(
        map['provider'],
        AgentcoreGatewayTargetTargetConfigurationInferenceProvider.fromMap,
      ),
    );
  }
}
