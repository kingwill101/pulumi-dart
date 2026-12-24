// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_ipconfiguration.dart';
import 'delegation.dart';
import 'ipam_pool_prefix_allocation.dart';
import 'network_security_group.dart';
import 'route_table.dart';
import 'service_endpoint_policy.dart';
import 'service_endpoint_properties_format.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_subnet_args_doc}
/// The set of arguments for Subnet.
/// {@endtemplate}
/// {@macro pulumi_network_subnet_args_doc}
class SubnetArgs {
  /// The address prefix for the subnet.
  final pulumi.Input<String?>? addressPrefix;

  /// List of address prefixes for the subnet.
  final pulumi.Input<List<String>?>? addressPrefixes;

  /// Application gateway IP configurations of virtual network resource.
  final pulumi.Input<List<ApplicationGatewayIPConfiguration>?>?
  applicationGatewayIPConfigurations;

  /// Set this property to false to disable default outbound connectivity for all VMs in the subnet. This property can only be set at the time of subnet creation and cannot be updated for an existing subnet.
  final pulumi.Input<bool?>? defaultOutboundAccess;

  /// An array of references to the delegations on the subnet.
  final pulumi.Input<List<Delegation>?>? delegations;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// Array of IpAllocation which reference this subnet.
  final pulumi.Input<List<SubResource>?>? ipAllocations;

  /// A list of IPAM Pools for allocating IP address prefixes.
  final pulumi.Input<List<IpamPoolPrefixAllocation>?>?
  ipamPoolPrefixAllocations;

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name;

  /// Nat gateway associated with this subnet.
  final pulumi.Input<SubResource?>? natGateway;

  /// The reference to the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroup?>? networkSecurityGroup;

  /// Enable or Disable apply network policies on private end point in the subnet.
  final pulumi.Input<dynamic>? privateEndpointNetworkPolicies;

  /// Enable or Disable apply network policies on private link service in the subnet.
  final pulumi.Input<dynamic>? privateLinkServiceNetworkPolicies;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// The reference to the RouteTable resource.
  final pulumi.Input<RouteTable?>? routeTable;

  /// An array of service endpoint policies.
  final pulumi.Input<List<ServiceEndpointPolicy>?>? serviceEndpointPolicies;

  /// An array of service endpoints.
  final pulumi.Input<List<ServiceEndpointPropertiesFormat>?>? serviceEndpoints;

  /// Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  final pulumi.Input<dynamic>? sharingScope;

  /// The name of the subnet.
  final pulumi.Input<String?>? subnetName;

  /// Resource type.
  final pulumi.Input<String?>? type;

  /// The name of the virtual network.
  final pulumi.Input<String> virtualNetworkName;

  /// Creates a new [SubnetArgs].
  /// [addressPrefix] The address prefix for the subnet.
  /// [addressPrefixes] List of address prefixes for the subnet.
  /// [applicationGatewayIPConfigurations] Application gateway IP configurations of virtual network resource.
  /// [defaultOutboundAccess] Set this property to false to disable default outbound connectivity for all VMs in the subnet. This property can only be set at the time of subnet creation and cannot be updated for an existing subnet.
  /// [delegations] An array of references to the delegations on the subnet.
  /// [id] Resource ID.
  /// [ipAllocations] Array of IpAllocation which reference this subnet.
  /// [ipamPoolPrefixAllocations] A list of IPAM Pools for allocating IP address prefixes.
  /// [name] The name of the resource that is unique within a resource group. This name can be used to access the resource.
  /// [natGateway] Nat gateway associated with this subnet.
  /// [networkSecurityGroup] The reference to the NetworkSecurityGroup resource.
  /// [privateEndpointNetworkPolicies] Enable or Disable apply network policies on private end point in the subnet.
  /// [privateLinkServiceNetworkPolicies] Enable or Disable apply network policies on private link service in the subnet.
  /// [resourceGroupName] The name of the resource group.
  /// [routeTable] The reference to the RouteTable resource.
  /// [serviceEndpointPolicies] An array of service endpoint policies.
  /// [serviceEndpoints] An array of service endpoints.
  /// [sharingScope] Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
  /// [subnetName] The name of the subnet.
  /// [type] Resource type.
  /// [virtualNetworkName] The name of the virtual network.
  new({
    this.addressPrefix,
    this.addressPrefixes,
    this.applicationGatewayIPConfigurations,
    this.defaultOutboundAccess,
    this.delegations,
    this.id,
    this.ipAllocations,
    this.ipamPoolPrefixAllocations,
    this.name,
    this.natGateway,
    this.networkSecurityGroup,
    pulumi.Input<dynamic>? privateEndpointNetworkPolicies,
    pulumi.Input<dynamic>? privateLinkServiceNetworkPolicies,
    required this.resourceGroupName,
    this.routeTable,
    this.serviceEndpointPolicies,
    this.serviceEndpoints,
    this.sharingScope,
    this.subnetName,
    this.type,
    required this.virtualNetworkName,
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
            List<ApplicationGatewayIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            applicationGatewayIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultOutboundAccess': ?defaultOutboundAccess,
      'delegations':
          ?pulumi.Input.mapOptionalInputValue<
            List<Delegation>,
            List<Map<String, dynamic>>
          >(
            delegations,
            (value) =>
                pulumi.Input.encodeList<Delegation, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'ipAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            ipAllocations,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ipamPoolPrefixAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpamPoolPrefixAllocation>,
            List<Map<String, dynamic>>
          >(
            ipamPoolPrefixAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  IpamPoolPrefixAllocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroup,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'privateEndpointNetworkPolicies': ?privateEndpointNetworkPolicies,
      'privateLinkServiceNetworkPolicies': ?privateLinkServiceNetworkPolicies,
      'resourceGroupName': resourceGroupName,
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<RouteTable, Map<String, dynamic>>(
            routeTable,
            (value) => value.toMap(),
          ),
      'serviceEndpointPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicy>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPropertiesFormat>,
            List<Map<String, dynamic>>
          >(
            serviceEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPropertiesFormat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sharingScope': ?sharingScope,
      'subnetName': ?subnetName,
      'type': ?type,
      'virtualNetworkName': virtualNetworkName,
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
          ApplicationGatewayIPConfiguration.fromMap,
        ),
      ),
      defaultOutboundAccess: pulumi.decodeOptionalInput(
        map['defaultOutboundAccess'],
        pulumi.decodeBool,
      ),
      delegations: pulumi.decodeOptionalInput(
        map['delegations'],
        (value) => pulumi.decodeObjectList(value, Delegation.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAllocations: pulumi.decodeOptionalInput(
        map['ipAllocations'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      ipamPoolPrefixAllocations: pulumi.decodeOptionalInput(
        map['ipamPoolPrefixAllocations'],
        (value) =>
            pulumi.decodeObjectList(value, IpamPoolPrefixAllocation.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        SubResource.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroup.fromMap,
      ),
      privateEndpointNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateEndpointNetworkPolicies'],
        (value) => value,
      ),
      privateLinkServiceNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateLinkServiceNetworkPolicies'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTable.fromMap,
      ),
      serviceEndpointPolicies: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceEndpointPolicy.fromMap),
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPropertiesFormat.fromMap,
        ),
      ),
      sharingScope: pulumi.decodeOptionalInput(
        map['sharingScope'],
        (value) => value,
      ),
      subnetName: pulumi.decodeOptionalInput(
        map['subnetName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
