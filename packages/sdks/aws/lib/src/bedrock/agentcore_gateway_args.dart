// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_authorizer_configuration.dart';
import 'agentcore_gateway_interceptor_configuration.dart';
import 'agentcore_gateway_policy_engine_configuration.dart';
import 'agentcore_gateway_protocol_configuration.dart';
import 'agentcore_gateway_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_gateway_agentcore_gateway_args_doc}
/// The set of arguments for AgentcoreGateway.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_gateway_agentcore_gateway_args_doc}
class const AgentcoreGatewayArgs({
  /// Configuration for request authorization. Required when `authorizerType` is set to `CUSTOM_JWT`. See `authorizerConfiguration` below.
  final pulumi.Input<AgentcoreGatewayAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Type of authorizer to use. Valid values: `CUSTOM_JWT`, `AWS_IAM`, `NONE`, `AUTHENTICATE_ONLY`. When set to `CUSTOM_JWT`, `authorizerConfiguration` block is required.
  required final pulumi.Input<String> authorizerType,

  /// Description of the gateway.
  final pulumi.Input<String?>? description,

  /// Exception level for the gateway. Valid values: `DEBUG`.
  final pulumi.Input<String?>? exceptionLevel,

  /// List of interceptor configurations for the gateway. Minimum of 1, maximum of 2. See `interceptorConfiguration` below.
  final pulumi.Input<List<AgentcoreGatewayInterceptorConfiguration>?>?
  interceptorConfigurations,

  /// ARN of the KMS key used to encrypt the gateway data.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the gateway.
  final pulumi.Input<String?>? name,

  /// Configuration for a policy engine associated with the gateway. A policy engine is a collection of policies that evaluates and authorizes agent tool calls. When associated with a gateway, the policy engine intercepts all agent requests and determines whether to allow or deny each action based on the defined policies. See `policyEngineConfiguration` below.
  final pulumi.Input<AgentcoreGatewayPolicyEngineConfiguration?>?
  policyEngineConfiguration,

  /// Protocol-specific configuration for the gateway. See `protocolConfiguration` below.
  final pulumi.Input<AgentcoreGatewayProtocolConfiguration?>?
  protocolConfiguration,

  /// Protocol type for the gateway. Valid values: `MCP`. Omit this argument to create a gateway that routes traffic directly to HTTP targets such as AgentCore Runtime agents (see `aws.bedrock.AgentcoreGatewayTarget` `target_configuration.http`).
  final pulumi.Input<String?>? protocolType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role that the gateway assumes to access AWS services.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentcoreGatewayTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'authorizerType': authorizerType,
      'description': ?description,
      'exceptionLevel': ?exceptionLevel,
      'interceptorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreGatewayInterceptorConfiguration>,
            List<Map<String, dynamic>>
          >(
            interceptorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayInterceptorConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'policyEngineConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayPolicyEngineConfiguration,
            Map<String, dynamic>
          >(policyEngineConfiguration, (value) => value.toMap()),
      'protocolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayProtocolConfiguration,
            Map<String, dynamic>
          >(protocolConfiguration, (value) => value.toMap()),
      'protocolType': ?protocolType,
      'region': ?region,
      'roleArn': roleArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        AgentcoreGatewayAuthorizerConfiguration.fromMap,
      ),
      authorizerType: pulumi.decodeInput(
        map['authorizerType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exceptionLevel: pulumi.decodeOptionalInput(
        map['exceptionLevel'],
        pulumi.decodeString,
      ),
      interceptorConfigurations: pulumi.decodeOptionalInput(
        map['interceptorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayInterceptorConfiguration.fromMap,
        ),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyEngineConfiguration: pulumi.decodeOptionalObjectInput(
        map['policyEngineConfiguration'],
        AgentcoreGatewayPolicyEngineConfiguration.fromMap,
      ),
      protocolConfiguration: pulumi.decodeOptionalObjectInput(
        map['protocolConfiguration'],
        AgentcoreGatewayProtocolConfiguration.fromMap,
      ),
      protocolType: pulumi.decodeOptionalInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreGatewayTimeouts.fromMap,
      ),
    );
  }
}
