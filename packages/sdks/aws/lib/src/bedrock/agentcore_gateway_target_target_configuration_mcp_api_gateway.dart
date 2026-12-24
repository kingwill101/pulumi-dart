// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_api_gateway_api_gateway_tool_configuration.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpApiGateway({
  /// Configuration for API Gateway tools. See `apiGatewayToolConfiguration` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfiguration?
  >?
  apiGatewayToolConfiguration,

  /// ID of the API Gateway REST API to invoke.
  required final pulumi.Input<String> restApiId,

  /// Stage name of the REST API to add as a target.
  required final pulumi.Input<String> stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGatewayToolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfiguration,
            Map<String, dynamic>
          >(apiGatewayToolConfiguration, (value) => value.toMap()),
      'restApiId': restApiId,
      'stage': stage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGatewayToolConfiguration: pulumi.decodeOptionalObjectInput(
        map['apiGatewayToolConfiguration'],
        AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfiguration
            .fromMap,
      ),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
    );
  }
}
