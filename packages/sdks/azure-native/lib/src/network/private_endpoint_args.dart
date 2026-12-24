// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_security_group.dart';
import 'custom_dns_config_properties_format.dart';
import 'extended_location.dart';
import 'private_endpoint_ipconfiguration.dart';
import 'private_link_service_connection.dart';
import 'subnet.dart';

/// {@template pulumi_network_private_endpoint_args_doc}
/// The set of arguments for PrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_network_private_endpoint_args_doc}
class const PrivateEndpointArgs({
  /// Application security groups in which the private endpoint IP configuration is included.
  final pulumi.Input<List<ApplicationSecurityGroup>?>?
  applicationSecurityGroups,

  /// An array of custom dns configurations.
  final pulumi.Input<List<CustomDnsConfigPropertiesFormat>?>? customDnsConfigs,

  /// The custom name of the network interface attached to the private endpoint.
  final pulumi.Input<String?>? customNetworkInterfaceName,

  /// The extended location of the load balancer.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of IP configurations of the private endpoint. This will be used to map to the First Party Service's endpoints.
  final pulumi.Input<List<PrivateEndpointIPConfiguration>?>? ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// A grouping of information about the connection to the remote resource. Used when the network admin does not have access to approve connections to the remote resource.
  final pulumi.Input<List<PrivateLinkServiceConnection>?>?
  manualPrivateLinkServiceConnections,

  /// The name of the private endpoint.
  final pulumi.Input<String?>? privateEndpointName,

  /// A grouping of information about the connection to the remote resource.
  final pulumi.Input<List<PrivateLinkServiceConnection>?>?
  privateLinkServiceConnections,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the subnet from which the private IP will be allocated.
  final pulumi.Input<Subnet?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            applicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customDnsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDnsConfigPropertiesFormat>,
            List<Map<String, dynamic>>
          >(
            customDnsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDnsConfigPropertiesFormat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customNetworkInterfaceName': ?customNetworkInterfaceName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'manualPrivateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnection>,
            List<Map<String, dynamic>>
          >(
            manualPrivateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointName': ?privateEndpointName,
      'privateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnection>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationSecurityGroup.fromMap),
      ),
      customDnsConfigs: pulumi.decodeOptionalInput(
        map['customDnsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDnsConfigPropertiesFormat.fromMap,
        ),
      ),
      customNetworkInterfaceName: pulumi.decodeOptionalInput(
        map['customNetworkInterfaceName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointIPConfiguration.fromMap,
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
          PrivateLinkServiceConnection.fromMap,
        ),
      ),
      privateEndpointName: pulumi.decodeOptionalInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['privateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnection.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
