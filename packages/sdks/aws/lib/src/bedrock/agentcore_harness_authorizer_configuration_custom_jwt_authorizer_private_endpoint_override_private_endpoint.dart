// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_managed_vpc_resource.dart';
import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_self_managed_lattice_resource.dart';

class const AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint({
  /// Managed VPC resource configuration. See `managedVpcResource` Block below.
  final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource?
  >?
  managedVpcResource,

  /// Self-managed VPC Lattice resource configuration. See `selfManagedLatticeResource` Block below.
  final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource?
  >?
  selfManagedLatticeResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedVpcResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource,
            Map<String, dynamic>
          >(managedVpcResource, (value) => value.toMap()),
      'selfManagedLatticeResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource,
            Map<String, dynamic>
          >(selfManagedLatticeResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedVpcResource: pulumi.decodeOptionalObjectInput(
        map['managedVpcResource'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource
            .fromMap,
      ),
      selfManagedLatticeResource: pulumi.decodeOptionalObjectInput(
        map['selfManagedLatticeResource'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
            .fromMap,
      ),
    );
  }
}
