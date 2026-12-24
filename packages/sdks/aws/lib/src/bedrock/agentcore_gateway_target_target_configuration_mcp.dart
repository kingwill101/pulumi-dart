// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_api_gateway.dart';
import 'agentcore_gateway_target_target_configuration_mcp_connector.dart';
import 'agentcore_gateway_target_target_configuration_mcp_lambda.dart';
import 'agentcore_gateway_target_target_configuration_mcp_mcp_server.dart';
import 'agentcore_gateway_target_target_configuration_mcp_open_api_schema.dart';
import 'agentcore_gateway_target_target_configuration_mcp_smithy_model.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcp({
  /// API Gateway target configuration. See `apiGateway` Block below.
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationMcpApiGateway?>?
  apiGateway,

  /// Connector integration target configuration. Connectors provide pre-built integrations with AWS services and third-party tools. See `target_configuration.mcp.connector` Block below.
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationMcpConnector?>?
  connector,

  /// Lambda function target configuration. See `lambda` Block below.
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationMcpLambda?>?
  lambda,

  /// MCP server target configuration. See `mcpServer` Block below.
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationMcpMcpServer?>?
  mcpServer,

  /// OpenAPI schema-based target configuration. Supports exactly one of `inlinePayload` (see `target_configuration.mcp.open_api_schema.inline_payload` Block) or `s3` (see `target_configuration.mcp.open_api_schema.s3` Block).
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchema?
  >?
  openApiSchema,

  /// Smithy model-based target configuration. Supports exactly one of `inlinePayload` (see `target_configuration.mcp.smithy_model.inline_payload` Block) or `s3` (see `target_configuration.mcp.smithy_model.s3` Block).
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationMcpSmithyModel?>?
  smithyModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGateway':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpApiGateway,
            Map<String, dynamic>
          >(apiGateway, (value) => value.toMap()),
      'connector':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpConnector,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
      'lambda':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
      'mcpServer':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpMcpServer,
            Map<String, dynamic>
          >(mcpServer, (value) => value.toMap()),
      'openApiSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchema,
            Map<String, dynamic>
          >(openApiSchema, (value) => value.toMap()),
      'smithyModel':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpSmithyModel,
            Map<String, dynamic>
          >(smithyModel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGateway: pulumi.decodeOptionalObjectInput(
        map['apiGateway'],
        AgentcoreGatewayTargetTargetConfigurationMcpApiGateway.fromMap,
      ),
      connector: pulumi.decodeOptionalObjectInput(
        map['connector'],
        AgentcoreGatewayTargetTargetConfigurationMcpConnector.fromMap,
      ),
      lambda: pulumi.decodeOptionalObjectInput(
        map['lambda'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambda.fromMap,
      ),
      mcpServer: pulumi.decodeOptionalObjectInput(
        map['mcpServer'],
        AgentcoreGatewayTargetTargetConfigurationMcpMcpServer.fromMap,
      ),
      openApiSchema: pulumi.decodeOptionalObjectInput(
        map['openApiSchema'],
        AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchema.fromMap,
      ),
      smithyModel: pulumi.decodeOptionalObjectInput(
        map['smithyModel'],
        AgentcoreGatewayTargetTargetConfigurationMcpSmithyModel.fromMap,
      ),
    );
  }
}
