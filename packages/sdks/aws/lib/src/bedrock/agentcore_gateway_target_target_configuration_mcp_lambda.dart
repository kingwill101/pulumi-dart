// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpLambda({
  /// ARN of the Lambda function to invoke.
  required final pulumi.Input<String> lambdaArn,

  /// Schema definition for the tool. See `toolSchema` Block below.
  required final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchema
  >
  toolSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaArn': lambdaArn,
      'toolSchema':
          pulumi.Input.mapInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchema,
            Map<String, dynamic>
          >(toolSchema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
      toolSchema: pulumi.decodeObjectInput(
        map['toolSchema'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchema.fromMap,
      ),
    );
  }
}
