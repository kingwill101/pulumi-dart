// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_deployment_spec_agent_gateway_config_agent_to_anywhere_config.dart';
import 'ai_reasoning_engine_spec_deployment_spec_agent_gateway_config_client_to_agent_config.dart';

class const AiReasoningEngineSpecDeploymentSpecAgentGatewayConfig({
  /// Optional. Configuration for traffic originating from the Reasoning Engine.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig?
  >?
  agentToAnywhereConfig,

  /// Optional. Configuration for traffic targeting the Reasoning Engine.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig?
  >?
  clientToAgentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentToAnywhereConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig,
            Map<String, dynamic>
          >(agentToAnywhereConfig, (value) => value.toMap()),
      'clientToAgentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig,
            Map<String, dynamic>
          >(clientToAgentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentToAnywhereConfig: pulumi.decodeOptionalObjectInput(
        map['agentToAnywhereConfig'],
        AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig
            .fromMap,
      ),
      clientToAgentConfig: pulumi.decodeOptionalObjectInput(
        map['clientToAgentConfig'],
        AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig
            .fromMap,
      ),
    );
  }
}
