// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'frontend_ipconfiguration_virtual_network_appliance_response.dart';
import 'network_interface_response.dart';
import 'private_endpoint_connection_virtual_network_appliance_response.dart';
import 'private_link_service_ip_configuration_response.dart';
import 'private_link_service_properties_auto_approval_response.dart';
import 'private_link_service_properties_visibility_response.dart';

/// Private link service resource.
class const PrivateLinkServiceVirtualNetworkApplianceResponse({
  /// The access mode of the private link service.
  final pulumi.Input<String?>? accessMode,

  /// The alias of the private link service.
  required final pulumi.Input<String> alias,

  /// The auto-approval list of the private link service.
  final pulumi.Input<PrivateLinkServicePropertiesAutoApprovalResponse?>?
  autoApproval,

  /// The destination IP address of the private link service.
  final pulumi.Input<String?>? destinationIPAddress,

  /// Whether the private link service is enabled for proxy protocol or not.
  final pulumi.Input<bool?>? enableProxyProtocol,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The extended location of the load balancer.
  final pulumi.Input<ExtendedLocationResponse?>? extendedLocation,

  /// The list of Fqdn.
  final pulumi.Input<List<String>?>? fqdns,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of private link service IP configurations.
  final pulumi.Input<List<PrivateLinkServiceIpConfigurationResponse>?>?
  ipConfigurations,

  /// An array of references to the load balancer IP configurations.
  final pulumi.Input<
    List<FrontendIPConfigurationVirtualNetworkApplianceResponse>?
  >?
  loadBalancerFrontendIpConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// An array of references to the network interfaces created for this private link service.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// An array of list about connections to the private endpoint.
  required final pulumi.Input<
    List<PrivateEndpointConnectionVirtualNetworkApplianceResponse>
  >
  privateEndpointConnections,

  /// The provisioning state of the private link service resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The visibility list of the private link service.
  final pulumi.Input<PrivateLinkServicePropertiesVisibilityResponse?>?
  visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'alias': alias,
      'autoApproval':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServicePropertiesAutoApprovalResponse,
            Map<String, dynamic>
          >(autoApproval, (value) => value.toMap()),
      'destinationIPAddress': ?destinationIPAddress,
      'enableProxyProtocol': ?enableProxyProtocol,
      'etag': etag,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'fqdns': ?fqdns,
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceIpConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceIpConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerFrontendIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontendIPConfigurationVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerFrontendIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FrontendIPConfigurationVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': name,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'tags': ?tags,
      'type': type,
      'visibility':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServicePropertiesVisibilityResponse,
            Map<String, dynamic>
          >(visibility, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      autoApproval: pulumi.decodeOptionalObjectInput(
        map['autoApproval'],
        PrivateLinkServicePropertiesAutoApprovalResponse.fromMap,
      ),
      destinationIPAddress: pulumi.decodeOptionalInput(
        map['destinationIPAddress'],
        pulumi.decodeString,
      ),
      enableProxyProtocol: pulumi.decodeOptionalInput(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceIpConfigurationResponse.fromMap,
        ),
      ),
      loadBalancerFrontendIpConfigurations: pulumi.decodeOptionalInput(
        map['loadBalancerFrontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontendIPConfigurationVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalObjectInput(
        map['visibility'],
        PrivateLinkServicePropertiesVisibilityResponse.fromMap,
      ),
    );
  }
}
