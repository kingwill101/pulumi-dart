// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_private_endpoint_managed_vpc_resource.dart';
import 'agentcore_gateway_target_private_endpoint_self_managed_lattice_resource.dart';

class const AgentcoreGatewayTargetPrivateEndpoint({
  /// AWS creates and manages the VPC Lattice resource gateway and resource configuration on your behalf using a service-linked role. See `managedVpcResource` Block below.
  final pulumi.Input<AgentcoreGatewayTargetPrivateEndpointManagedVpcResource?>?
  managedVpcResource,

  /// Use an existing VPC Lattice resource configuration that you manage yourself. Useful for cross-account setups or advanced Lattice configurations. See `selfManagedLatticeResource` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource?
  >?
  selfManagedLatticeResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedVpcResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetPrivateEndpointManagedVpcResource,
            Map<String, dynamic>
          >(managedVpcResource, (value) => value.toMap()),
      'selfManagedLatticeResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource,
            Map<String, dynamic>
          >(selfManagedLatticeResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedVpcResource: pulumi.decodeOptionalObjectInput(
        map['managedVpcResource'],
        AgentcoreGatewayTargetPrivateEndpointManagedVpcResource.fromMap,
      ),
      selfManagedLatticeResource: pulumi.decodeOptionalObjectInput(
        map['selfManagedLatticeResource'],
        AgentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource.fromMap,
      ),
    );
  }
}
