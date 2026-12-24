// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_managed_vpc_resource.dart';
import 'agentcore_agent_runtime_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_self_managed_lattice_resource.dart';

class const AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint({
  /// Managed VPC resource configuration. See `managedVpcResource` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource?
  >?
  managedVpcResource,

  /// Self-managed VPC Lattice resource configuration. See `selfManagedLatticeResource` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource?
  >?
  selfManagedLatticeResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedVpcResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource,
            Map<String, dynamic>
          >(managedVpcResource, (value) => value.toMap()),
      'selfManagedLatticeResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource,
            Map<String, dynamic>
          >(selfManagedLatticeResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedVpcResource: pulumi.decodeOptionalObjectInput(
        map['managedVpcResource'],
        AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource
            .fromMap,
      ),
      selfManagedLatticeResource: pulumi.decodeOptionalObjectInput(
        map['selfManagedLatticeResource'],
        AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
            .fromMap,
      ),
    );
  }
}
