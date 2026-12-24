// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_security_group_response.dart';
import 'custom_dns_config_properties_format_response.dart';
import 'extended_location_response.dart';
import 'network_interface_response.dart';
import 'private_endpoint_ipconfiguration_response.dart';
import 'private_link_service_connection_response.dart';
import 'subnet_response.dart';

/// Private endpoint resource.
class const PrivateEndpointResponse({
  /// Application security groups in which the private endpoint IP configuration is included.
  final pulumi.Input<List<ApplicationSecurityGroupResponse>?>?
  applicationSecurityGroups,

  /// An array of custom dns configurations.
  final pulumi.Input<List<CustomDnsConfigPropertiesFormatResponse>?>?
  customDnsConfigs,

  /// The custom name of the network interface attached to the private endpoint.
  final pulumi.Input<String?>? customNetworkInterfaceName,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The extended location of the load balancer.
  final pulumi.Input<ExtendedLocationResponse?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of IP configurations of the private endpoint. This will be used to map to the First Party Service's endpoints.
  final pulumi.Input<List<PrivateEndpointIPConfigurationResponse>?>?
  ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// A grouping of information about the connection to the remote resource. Used when the network admin does not have access to approve connections to the remote resource.
  final pulumi.Input<List<PrivateLinkServiceConnectionResponse>?>?
  manualPrivateLinkServiceConnections,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// An array of references to the network interfaces created for this private endpoint.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// A grouping of information about the connection to the remote resource.
  final pulumi.Input<List<PrivateLinkServiceConnectionResponse>?>?
  privateLinkServiceConnections,

  /// The provisioning state of the private endpoint resource.
  required final pulumi.Input<String> provisioningState,

  /// The ID of the subnet from which the private IP will be allocated.
  final pulumi.Input<SubnetResponse?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroupResponse>,
            List<Map<String, dynamic>>
          >(
            applicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customDnsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDnsConfigPropertiesFormatResponse>,
            List<Map<String, dynamic>>
          >(
            customDnsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDnsConfigPropertiesFormatResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customNetworkInterfaceName': ?customNetworkInterfaceName,
      'etag': etag,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'manualPrivateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            manualPrivateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'privateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      customDnsConfigs: pulumi.decodeOptionalInput(
        map['customDnsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDnsConfigPropertiesFormatResponse.fromMap,
        ),
      ),
      customNetworkInterfaceName: pulumi.decodeOptionalInput(
        map['customNetworkInterfaceName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manualPrivateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      privateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['privateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
