// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_ipconfiguration_response.dart';
import 'delegation_response.dart';
import 'ipam_pool_prefix_allocation_response.dart';
import 'ipconfiguration_profile_virtual_network_appliance_response.dart';
import 'ipconfiguration_virtual_network_appliance_response.dart';
import 'network_security_group_virtual_network_appliance_response.dart';
import 'private_endpoint_virtual_network_appliance_response.dart';
import 'resource_navigation_link_response.dart';
import 'route_table_virtual_network_appliance_response.dart';
import 'service_association_link_response.dart';
import 'service_endpoint_policy_virtual_network_appliance_response.dart';
import 'service_endpoint_properties_format_response.dart';
import 'sub_resource_response.dart';

/// Subnet in a virtual network resource.
class SubnetResponseV2 {
  /// The address prefix for the subnet.
  final pulumi.Input<String?>? addressPrefix;

  /// List of address prefixes for the subnet.
  final pulumi.Input<List<String>?>? addressPrefixes;

  /// Application gateway IP configurations of virtual network resource.
  final pulumi.Input<List<ApplicationGatewayIPConfigurationResponse>?>?
  applicationGatewayIPConfigurations;

  /// Set this property to false to disable default outbound connectivity for all VMs in the subnet.
  final pulumi.Input<bool?>? defaultOutboundAccess;

  /// An array of references to the delegations on the subnet.
  final pulumi.Input<List<DelegationResponse>?>? delegations;

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String> etag;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// Array of IpAllocation which reference this subnet.
  final pulumi.Input<List<SubResourceResponse>?>? ipAllocations;

  /// Array of IP configuration profiles which reference this subnet.
  final pulumi.Input<
    List<IPConfigurationProfileVirtualNetworkApplianceResponse>
  >
  ipConfigurationProfiles;

  /// An array of references to the network interface IP configurations using subnet.
  final pulumi.Input<List<IPConfigurationVirtualNetworkApplianceResponse>>
  ipConfigurations;

  /// A list of IPAM Pools for allocating IP address prefixes.
  final pulumi.Input<List<IpamPoolPrefixAllocationResponse>?>?
  ipamPoolPrefixAllocations;

  /// Name of the resource.
  final pulumi.Input<String?>? name;

  /// Nat gateway associated with this subnet.
  final pulumi.Input<SubResourceResponse?>? natGateway;

  /// The reference to the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroupVirtualNetworkApplianceResponse?>?
  networkSecurityGroup;

  /// Enable or Disable apply network policies on private end point in the subnet.
  final pulumi.Input<String?>? privateEndpointNetworkPolicies;

  /// An array of references to private endpoints.
  final pulumi.Input<List<PrivateEndpointVirtualNetworkApplianceResponse>>
  privateEndpoints;

  /// Enable or Disable apply network policies on private link service in the subnet.
  final pulumi.Input<String?>? privateLinkServiceNetworkPolicies;

  /// The provisioning state of the subnet resource.
  final pulumi.Input<String> provisioningState;

  /// A read-only string identifying the intention of use for this subnet based on delegations and other user-defined properties.
  final pulumi.Input<String> purpose;

  /// An array of references to the external resources using subnet.
  final pulumi.Input<List<ResourceNavigationLinkResponse>>
  resourceNavigationLinks;

  /// The reference to the RouteTable resource.
  final pulumi.Input<RouteTableVirtualNetworkApplianceResponse?>? routeTable;

  /// An array of references to services injecting into this subnet.
  final pulumi.Input<List<ServiceAssociationLinkResponse>>
  serviceAssociationLinks;

  /// An array of service endpoint policies.
  final pulumi.Input<
    List<ServiceEndpointPolicyVirtualNetworkApplianceResponse>?
  >?
  serviceEndpointPolicies;

  /// An array of service endpoints.
  final pulumi.Input<List<ServiceEndpointPropertiesFormatResponse>?>?
  serviceEndpoints;

  /// Reference to an existing service gateway.
  final pulumi.Input<SubResourceResponse?>? serviceGateway;

  /// Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  final pulumi.Input<String?>? sharingScope;

  /// Resource type.
  final pulumi.Input<String> type;

  /// Creates a new [SubnetResponseV2].
  /// [addressPrefix] The address prefix for the subnet.
  /// [addressPrefixes] List of address prefixes for the subnet.
  /// [applicationGatewayIPConfigurations] Application gateway IP configurations of virtual network resource.
  /// [defaultOutboundAccess] Set this property to false to disable default outbound connectivity for all VMs in the subnet.
  /// [delegations] An array of references to the delegations on the subnet.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Resource ID.
  /// [ipAllocations] Array of IpAllocation which reference this subnet.
  /// [ipConfigurationProfiles] Array of IP configuration profiles which reference this subnet.
  /// [ipConfigurations] An array of references to the network interface IP configurations using subnet.
  /// [ipamPoolPrefixAllocations] A list of IPAM Pools for allocating IP address prefixes.
  /// [name] Name of the resource.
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
  /// [serviceGateway] Reference to an existing service gateway.
  /// [sharingScope] Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  /// [type] Resource type.
  new({
    this.addressPrefix,
    this.addressPrefixes,
    this.applicationGatewayIPConfigurations,
    this.defaultOutboundAccess,
    this.delegations,
    required this.etag,
    this.id,
    this.ipAllocations,
    required this.ipConfigurationProfiles,
    required this.ipConfigurations,
    this.ipamPoolPrefixAllocations,
    this.name,
    this.natGateway,
    this.networkSecurityGroup,
    pulumi.Input<String?>? privateEndpointNetworkPolicies,
    required this.privateEndpoints,
    pulumi.Input<String?>? privateLinkServiceNetworkPolicies,
    required this.provisioningState,
    required this.purpose,
    required this.resourceNavigationLinks,
    this.routeTable,
    required this.serviceAssociationLinks,
    this.serviceEndpointPolicies,
    this.serviceEndpoints,
    this.serviceGateway,
    this.sharingScope,
    required this.type,
  }) : privateEndpointNetworkPolicies =
           privateEndpointNetworkPolicies ?? pulumi.Input.fromValue('Disabled'),
       privateLinkServiceNetworkPolicies =
           privateLinkServiceNetworkPolicies ??
           pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixes': ?addressPrefixes,
      'applicationGatewayIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            applicationGatewayIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultOutboundAccess': ?defaultOutboundAccess,
      'delegations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DelegationResponse>,
            List<Map<String, dynamic>>
          >(
            delegations,
            (value) =>
                pulumi.Input.encodeList<
                  DelegationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'id': ?id,
      'ipAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            ipAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationProfiles':
          pulumi.Input.mapInputValue<
            List<IPConfigurationProfileVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurationProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationProfileVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<IPConfigurationVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipamPoolPrefixAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpamPoolPrefixAllocationResponse>,
            List<Map<String, dynamic>>
          >(
            ipamPoolPrefixAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  IpamPoolPrefixAllocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroupVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'privateEndpointNetworkPolicies': ?privateEndpointNetworkPolicies,
      'privateEndpoints':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkServiceNetworkPolicies': ?privateLinkServiceNetworkPolicies,
      'provisioningState': provisioningState,
      'purpose': purpose,
      'resourceNavigationLinks':
          pulumi.Input.mapInputValue<
            List<ResourceNavigationLinkResponse>,
            List<Map<String, dynamic>>
          >(
            resourceNavigationLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceNavigationLinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTableVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(routeTable, (value) => value.toMap()),
      'serviceAssociationLinks':
          pulumi.Input.mapInputValue<
            List<ServiceAssociationLinkResponse>,
            List<Map<String, dynamic>>
          >(
            serviceAssociationLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAssociationLinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpointPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicyVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPropertiesFormatResponse>,
            List<Map<String, dynamic>>
          >(
            serviceEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPropertiesFormatResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(serviceGateway, (value) => value.toMap()),
      'sharingScope': ?sharingScope,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationGatewayIPConfigurations: pulumi.decodeOptionalInput(
        map['applicationGatewayIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      defaultOutboundAccess: pulumi.decodeOptionalInput(
        map['defaultOutboundAccess'],
        pulumi.decodeBool,
      ),
      delegations: pulumi.decodeOptionalInput(
        map['delegations'],
        (value) => pulumi.decodeObjectList(value, DelegationResponse.fromMap),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAllocations: pulumi.decodeOptionalInput(
        map['ipAllocations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      ipConfigurationProfiles: pulumi.decodeInput(
        map['ipConfigurationProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationProfileVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      ipamPoolPrefixAllocations: pulumi.decodeOptionalInput(
        map['ipamPoolPrefixAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          IpamPoolPrefixAllocationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        SubResourceResponse.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupVirtualNetworkApplianceResponse.fromMap,
      ),
      privateEndpointNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateEndpointNetworkPolicies'],
        pulumi.decodeString,
      ),
      privateEndpoints: pulumi.decodeInput(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      privateLinkServiceNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateLinkServiceNetworkPolicies'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeInput(map['purpose'], pulumi.decodeString),
      resourceNavigationLinks: pulumi.decodeInput(
        map['resourceNavigationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceNavigationLinkResponse.fromMap,
        ),
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTableVirtualNetworkApplianceResponse.fromMap,
      ),
      serviceAssociationLinks: pulumi.decodeInput(
        map['serviceAssociationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAssociationLinkResponse.fromMap,
        ),
      ),
      serviceEndpointPolicies: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPropertiesFormatResponse.fromMap,
        ),
      ),
      serviceGateway: pulumi.decodeOptionalObjectInput(
        map['serviceGateway'],
        SubResourceResponse.fromMap,
      ),
      sharingScope: pulumi.decodeOptionalInput(
        map['sharingScope'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
