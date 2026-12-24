// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_interface_endpoint_response.dart';
import 'interface_endpoint_response.dart';
import 'ipconfiguration_interface_endpoint_response.dart';
import 'ipconfiguration_profile_interface_endpoint_response.dart';
import 'network_security_group_interface_endpoint_response.dart';
import 'resource_navigation_link_interface_endpoint_response.dart';
import 'route_table_interface_endpoint_response.dart';
import 'service_association_link_interface_endpoint_response.dart';
import 'service_endpoint_policy_interface_endpoint_response.dart';
import 'service_endpoint_properties_format_interface_endpoint_response.dart';
import 'sub_resource_response.dart';

/// Subnet in a virtual network resource.
class const SubnetInterfaceEndpointResponse({
  /// The address prefix for the subnet.
  final pulumi.Input<String?>? addressPrefix,

  /// List of  address prefixes for the subnet.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// Gets an array of references to the delegations on the subnet.
  final pulumi.Input<List<DelegationInterfaceEndpointResponse>?>? delegations,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of references to interface endpoints
  required final pulumi.Input<List<InterfaceEndpointResponse>>
  interfaceEndpoints,

  /// Array of IP configuration profiles which reference this subnet.
  required final pulumi.Input<
    List<IPConfigurationProfileInterfaceEndpointResponse>
  >
  ipConfigurationProfiles,

  /// Gets an array of references to the network interface IP configurations using subnet.
  required final pulumi.Input<List<IPConfigurationInterfaceEndpointResponse>>
  ipConfigurations,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Nat gateway associated with this subnet.
  final pulumi.Input<SubResourceResponse?>? natGateway,

  /// The reference of the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroupInterfaceEndpointResponse?>?
  networkSecurityGroup,

  /// The provisioning state of the resource.
  final pulumi.Input<String?>? provisioningState,

  /// A read-only string identifying the intention of use for this subnet based on delegations and other user-defined properties.
  required final pulumi.Input<String> purpose,

  /// Gets an array of references to the external resources using subnet.
  final pulumi.Input<List<ResourceNavigationLinkInterfaceEndpointResponse>?>?
  resourceNavigationLinks,

  /// The reference of the RouteTable resource.
  final pulumi.Input<RouteTableInterfaceEndpointResponse?>? routeTable,

  /// Gets an array of references to services injecting into this subnet.
  final pulumi.Input<List<ServiceAssociationLinkInterfaceEndpointResponse>?>?
  serviceAssociationLinks,

  /// An array of service endpoint policies.
  final pulumi.Input<List<ServiceEndpointPolicyInterfaceEndpointResponse>?>?
  serviceEndpointPolicies,

  /// An array of service endpoints.
  final pulumi.Input<
    List<ServiceEndpointPropertiesFormatInterfaceEndpointResponse>?
  >?
  serviceEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixes': ?addressPrefixes,
      'delegations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DelegationInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            delegations,
            (value) =>
                pulumi.Input.encodeList<
                  DelegationInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'id': ?id,
      'interfaceEndpoints':
          pulumi.Input.mapInputValue<
            List<InterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            interfaceEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  InterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationProfiles':
          pulumi.Input.mapInputValue<
            List<IPConfigurationProfileInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurationProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationProfileInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<IPConfigurationInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationInterfaceEndpointResponse,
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
            NetworkSecurityGroupInterfaceEndpointResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'purpose': purpose,
      'resourceNavigationLinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceNavigationLinkInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            resourceNavigationLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceNavigationLinkInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTableInterfaceEndpointResponse,
            Map<String, dynamic>
          >(routeTable, (value) => value.toMap()),
      'serviceAssociationLinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAssociationLinkInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            serviceAssociationLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAssociationLinkInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpointPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicyInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPropertiesFormatInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            serviceEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPropertiesFormatInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      delegations: pulumi.decodeOptionalInput(
        map['delegations'],
        (value) => pulumi.decodeObjectList(
          value,
          DelegationInterfaceEndpointResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceEndpoints: pulumi.decodeInput(
        map['interfaceEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, InterfaceEndpointResponse.fromMap),
      ),
      ipConfigurationProfiles: pulumi.decodeInput(
        map['ipConfigurationProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationProfileInterfaceEndpointResponse.fromMap,
        ),
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationInterfaceEndpointResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        SubResourceResponse.fromMap,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupInterfaceEndpointResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeInput(map['purpose'], pulumi.decodeString),
      resourceNavigationLinks: pulumi.decodeOptionalInput(
        map['resourceNavigationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceNavigationLinkInterfaceEndpointResponse.fromMap,
        ),
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        RouteTableInterfaceEndpointResponse.fromMap,
      ),
      serviceAssociationLinks: pulumi.decodeOptionalInput(
        map['serviceAssociationLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAssociationLinkInterfaceEndpointResponse.fromMap,
        ),
      ),
      serviceEndpointPolicies: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyInterfaceEndpointResponse.fromMap,
        ),
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPropertiesFormatInterfaceEndpointResponse.fromMap,
        ),
      ),
    );
  }
}
