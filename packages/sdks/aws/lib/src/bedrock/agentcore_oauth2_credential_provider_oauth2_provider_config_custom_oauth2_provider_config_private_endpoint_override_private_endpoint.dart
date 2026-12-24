// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config_private_endpoint_override_private_endpoint_managed_vpc_resource.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config_private_endpoint_override_private_endpoint_self_managed_lattice_resource.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpoint({
  /// Service-managed VPC resource configuration. See `managedVpcResource` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointManagedVpcResource?
  >?
  managedVpcResource,

  /// Self-managed VPC Lattice resource configuration. See `selfManagedLatticeResource` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource?
  >?
  selfManagedLatticeResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedVpcResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointManagedVpcResource,
            Map<String, dynamic>
          >(managedVpcResource, (value) => value.toMap()),
      'selfManagedLatticeResource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource,
            Map<String, dynamic>
          >(selfManagedLatticeResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedVpcResource: pulumi.decodeOptionalObjectInput(
        map['managedVpcResource'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointManagedVpcResource
            .fromMap,
      ),
      selfManagedLatticeResource: pulumi.decodeOptionalObjectInput(
        map['selfManagedLatticeResource'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource
            .fromMap,
      ),
    );
  }
}
