// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_managed_vpc_resource.dart';
import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint_self_managed_lattice_resource.dart';

class const GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint({
  /// Private endpoint backed by a service-managed VPC resource. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource
    >
  >
  managedVpcResources,

  /// Private endpoint backed by a self-managed VPC Lattice resource configuration. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
    >
  >
  selfManagedLatticeResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedVpcResources':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource
            >,
            List<Map<String, dynamic>>
          >(
            managedVpcResources,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selfManagedLatticeResources':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
            >,
            List<Map<String, dynamic>>
          >(
            selfManagedLatticeResources,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedVpcResources: pulumi.decodeInput(
        map['managedVpcResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource
              .fromMap,
        ),
      ),
      selfManagedLatticeResources: pulumi.decodeInput(
        map['selfManagedLatticeResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
              .fromMap,
        ),
      ),
    );
  }
}
