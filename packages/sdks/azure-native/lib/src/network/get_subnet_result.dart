// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_ipconfiguration_response.dart';
import 'delegation_response.dart';
import 'ipam_pool_prefix_allocation_response.dart';
import 'ipconfiguration_profile_response.dart';
import 'ipconfiguration_response.dart';
import 'network_security_group_response.dart';
import 'private_endpoint_response.dart';
import 'resource_navigation_link_response.dart';
import 'route_table_response.dart';
import 'service_association_link_response.dart';
import 'service_endpoint_policy_response.dart';
import 'service_endpoint_properties_format_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getSubnet.
class GetSubnetResult {
  /// The address prefix for the subnet.
  final String? addressPrefix;

  /// List of address prefixes for the subnet.
  final List<String>? addressPrefixes;

  /// Application gateway IP configurations of virtual network resource.
  final List<ApplicationGatewayIPConfigurationResponse>?
  applicationGatewayIPConfigurations;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Set this property to false to disable default outbound connectivity for all VMs in the subnet. This property can only be set at the time of subnet creation and cannot be updated for an existing subnet.
  final bool? defaultOutboundAccess;

  /// An array of references to the delegations on the subnet.
  final List<DelegationResponse>? delegations;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// Resource ID.
  final String? id;

  /// Array of IpAllocation which reference this subnet.
  final List<SubResourceResponse>? ipAllocations;

  /// Array of IP configuration profiles which reference this subnet.
  final List<IPConfigurationProfileResponse>? ipConfigurationProfiles;

  /// An array of references to the network interface IP configurations using subnet.
  final List<IPConfigurationResponse>? ipConfigurations;

  /// A list of IPAM Pools for allocating IP address prefixes.
  final List<IpamPoolPrefixAllocationResponse>? ipamPoolPrefixAllocations;

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name;

  /// Nat gateway associated with this subnet.
  final SubResourceResponse? natGateway;

  /// The reference to the NetworkSecurityGroup resource.
  final NetworkSecurityGroupResponse? networkSecurityGroup;

  /// Enable or Disable apply network policies on private end point in the subnet.
  final String? privateEndpointNetworkPolicies;

  /// An array of references to private endpoints.
  final List<PrivateEndpointResponse>? privateEndpoints;

  /// Enable or Disable apply network policies on private link service in the subnet.
  final String? privateLinkServiceNetworkPolicies;

  /// The provisioning state of the subnet resource.
  final String? provisioningState;

  /// A read-only string identifying the intention of use for this subnet based on delegations and other user-defined properties.
  final String? purpose;

  /// An array of references to the external resources using subnet.
  final List<ResourceNavigationLinkResponse>? resourceNavigationLinks;

  /// The reference to the RouteTable resource.
  final RouteTableResponse? routeTable;

  /// An array of references to services injecting into this subnet.
  final List<ServiceAssociationLinkResponse>? serviceAssociationLinks;

  /// An array of service endpoint policies.
  final List<ServiceEndpointPolicyResponse>? serviceEndpointPolicies;

  /// An array of service endpoints.
  final List<ServiceEndpointPropertiesFormatResponse>? serviceEndpoints;

  /// Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  final String? sharingScope;

  /// Resource type.
  final String? type;

  /// Creates a new [GetSubnetResult].
  /// [addressPrefix] The address prefix for the subnet.
  /// [addressPrefixes] List of address prefixes for the subnet.
  /// [applicationGatewayIPConfigurations] Application gateway IP configurations of virtual network resource.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [defaultOutboundAccess] Set this property to false to disable default outbound connectivity for all VMs in the subnet. This property can only be set at the time of subnet creation and cannot be updated for an existing subnet.
  /// [delegations] An array of references to the delegations on the subnet.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Resource ID.
  /// [ipAllocations] Array of IpAllocation which reference this subnet.
  /// [ipConfigurationProfiles] Array of IP configuration profiles which reference this subnet.
  /// [ipConfigurations] An array of references to the network interface IP configurations using subnet.
  /// [ipamPoolPrefixAllocations] A list of IPAM Pools for allocating IP address prefixes.
  /// [name] The name of the resource that is unique within a resource group. This name can be used to access the resource.
  /// [natGateway] Nat gateway associated with this subnet.
  /// [networkSecurityGroup] The reference to the NetworkSecurityGroup resource.
  /// [privateEndpointNetworkPolicies] Enable or Disable apply network policies on private end point in the subnet.
  /// [privateEndpoints] An array of references to private endpoints.
  /// [privateLinkServiceNetworkPolicies] Enable or Disable apply network policies on private link service in the subnet.
  /// [provisioningState] The provisioning state of the subnet resource.
  /// [purpose] A read-only string identifying the intention of use for this subnet based on delegations and other user-defined properties.
  /// [resourceNavigationLinks] An array of references to the external resources using subnet.
  /// [routeTable] The reference to the RouteTable resource.
  /// [serviceAssociationLinks] An array of references to services injecting into this subnet.
  /// [serviceEndpointPolicies] An array of service endpoint policies.
  /// [serviceEndpoints] An array of service endpoints.
  /// [sharingScope] Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  /// [type] Resource type.
  new({
    this.addressPrefix,
    this.addressPrefixes,
    this.applicationGatewayIPConfigurations,
    this.azureApiVersion,
    this.defaultOutboundAccess,
    this.delegations,
    this.etag,
    this.id,
    this.ipAllocations,
    this.ipConfigurationProfiles,
    this.ipConfigurations,
    this.ipamPoolPrefixAllocations,
    this.name,
    this.natGateway,
    this.networkSecurityGroup,
    String? privateEndpointNetworkPolicies,
    this.privateEndpoints,
    String? privateLinkServiceNetworkPolicies,
    this.provisioningState,
    this.purpose,
    this.resourceNavigationLinks,
    this.routeTable,
    this.serviceAssociationLinks,
    this.serviceEndpointPolicies,
    this.serviceEndpoints,
    this.sharingScope,
    this.type,
  }) : privateEndpointNetworkPolicies =
           privateEndpointNetworkPolicies ?? 'Disabled',
       privateLinkServiceNetworkPolicies =
           privateLinkServiceNetworkPolicies ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixes': ?addressPrefixes,
      'applicationGatewayIPConfigurations':
          ?switch (applicationGatewayIPConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ApplicationGatewayIPConfigurationResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'azureApiVersion': ?azureApiVersion,
      'defaultOutboundAccess': ?defaultOutboundAccess,
      'delegations': ?switch (delegations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DelegationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'id': ?id,
      'ipAllocations': ?switch (ipAllocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ipConfigurationProfiles': ?switch (ipConfigurationProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IPConfigurationProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipamPoolPrefixAllocations': ?switch (ipamPoolPrefixAllocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IpamPoolPrefixAllocationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'natGateway': ?natGateway?.toMap(),
      'networkSecurityGroup': ?networkSecurityGroup?.toMap(),
      'privateEndpointNetworkPolicies': ?privateEndpointNetworkPolicies,
      'privateEndpoints': ?switch (privateEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkServiceNetworkPolicies': ?privateLinkServiceNetworkPolicies,
      'provisioningState': ?provisioningState,
      'purpose': ?purpose,
      'resourceNavigationLinks': ?switch (resourceNavigationLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceNavigationLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routeTable': ?routeTable?.toMap(),
      'serviceAssociationLinks': ?switch (serviceAssociationLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceAssociationLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceEndpointPolicies': ?switch (serviceEndpointPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceEndpointPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceEndpoints': ?switch (serviceEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceEndpointPropertiesFormatResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sharingScope': ?sharingScope,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationGatewayIPConfigurations: pulumi.decodeOptional(
        map['applicationGatewayIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultOutboundAccess: pulumi.decodeOptional(
        map['defaultOutboundAccess'],
        pulumi.decodeBool,
      ),
      delegations: pulumi.decodeOptional(
        map['delegations'],
        (value) => pulumi.decodeObjectList(value, DelegationResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAllocations: pulumi.decodeOptional(
        map['ipAllocations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      ipConfigurationProfiles: pulumi.decodeOptional(
        map['ipConfigurationProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationProfileResponse.fromMap,
        ),
      ),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, IPConfigurationResponse.fromMap),
      ),
      ipamPoolPrefixAllocations: pulumi.decodeOptional(
        map['ipamPoolPrefixAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          IpamPoolPrefixAllocationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeNullableObject(
        map['natGateway'],
        SubResourceResponse.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeNullableObject(
        map['networkSecurityGroup'],
        NetworkSecurityGroupResponse.fromMap,
      ),
      privateEndpointNetworkPolicies: pulumi.decodeOptional(
        map['privateEndpointNetworkPolicies'],
        pulumi.decodeString,
      ),
      privateEndpoints: pulumi.decodeOptional(
        map['privateEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointResponse.fromMap),
      ),
      privateLinkServiceNetworkPolicies: pulumi.decodeOptional(
        map['privateLinkServiceNetworkPolicies'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeOptional(map['purpose'], pulumi.decodeString),
      resourceNavigationLinks: pulumi.decodeOptional(
        map['resourceNavigationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceNavigationLinkResponse.fromMap,
        ),
      ),
      routeTable: pulumi.decodeNullableObject(
        map['routeTable'],
        RouteTableResponse.fromMap,
      ),
      serviceAssociationLinks: pulumi.decodeOptional(
        map['serviceAssociationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAssociationLinkResponse.fromMap,
        ),
      ),
      serviceEndpointPolicies: pulumi.decodeOptional(
        map['serviceEndpointPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyResponse.fromMap,
        ),
      ),
      serviceEndpoints: pulumi.decodeOptional(
        map['serviceEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPropertiesFormatResponse.fromMap,
        ),
      ),
      sharingScope: pulumi.decodeOptional(
        map['sharingScope'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
