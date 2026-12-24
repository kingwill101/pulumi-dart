// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_credential_provider_configuration.dart';
import 'agentcore_gateway_target_metadata_configuration.dart';
import 'agentcore_gateway_target_private_endpoint.dart';
import 'agentcore_gateway_target_target_configuration.dart';
import 'agentcore_gateway_target_timeouts.dart';

/// Input properties used for looking up and filtering AgentcoreGatewayTarget resources.
class const AgentcoreGatewayTargetState({
  /// Configuration for authenticating requests to the target. Required when using `lambda`, `openApiSchema` and `smithyModel` in `mcp` block. If using `mcpServer` in `mcp` block with no authorization, it should not be specified. See `credentialProviderConfiguration` Block below.
  final pulumi.Input<AgentcoreGatewayTargetCredentialProviderConfiguration?>?
  credentialProviderConfiguration,

  /// Description of the gateway target.
  final pulumi.Input<String?>? description,

  /// Identifier of the gateway that this target belongs to.
  final pulumi.Input<String?>? gatewayIdentifier,

  /// Configuration for HTTP header and query parameter propagation between the gateway and target servers. See `metadataConfiguration` Block below.
  final pulumi.Input<AgentcoreGatewayTargetMetadataConfiguration?>?
  metadataConfiguration,

  /// Name of the gateway target.
  final pulumi.Input<String?>? name,

  /// Configuration for private connectivity from AgentCore Gateway to a resource inside your VPC. Traffic is routed through Amazon VPC Lattice and never traverses the public internet. See `privateEndpoint` Block below.
  final pulumi.Input<AgentcoreGatewayTargetPrivateEndpoint?>? privateEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for the target endpoint. See `targetConfiguration` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AgentcoreGatewayTargetTargetConfiguration?>?
  targetConfiguration,

  /// Unique identifier of the gateway target.
  final pulumi.Input<String?>? targetId,
  final pulumi.Input<AgentcoreGatewayTargetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialProviderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetCredentialProviderConfiguration,
            Map<String, dynamic>
          >(credentialProviderConfiguration, (value) => value.toMap()),
      'description': ?description,
      'gatewayIdentifier': ?gatewayIdentifier,
      'metadataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetMetadataConfiguration,
            Map<String, dynamic>
          >(metadataConfiguration, (value) => value.toMap()),
      'name': ?name,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetPrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'region': ?region,
      'targetConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfiguration,
            Map<String, dynamic>
          >(targetConfiguration, (value) => value.toMap()),
      'targetId': ?targetId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialProviderConfiguration: pulumi.decodeOptionalObjectInput(
        map['credentialProviderConfiguration'],
        AgentcoreGatewayTargetCredentialProviderConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gatewayIdentifier: pulumi.decodeOptionalInput(
        map['gatewayIdentifier'],
        pulumi.decodeString,
      ),
      metadataConfiguration: pulumi.decodeOptionalObjectInput(
        map['metadataConfiguration'],
        AgentcoreGatewayTargetMetadataConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        AgentcoreGatewayTargetPrivateEndpoint.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetConfiguration: pulumi.decodeOptionalObjectInput(
        map['targetConfiguration'],
        AgentcoreGatewayTargetTargetConfiguration.fromMap,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreGatewayTargetTimeouts.fromMap,
      ),
    );
  }
}
