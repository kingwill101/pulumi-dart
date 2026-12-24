// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_connection_information.dart';
import 'managed_resource_group_configuration.dart';

/// {@template pulumi_managednetworkfabric_network_fabric_controller_args_doc}
/// The set of arguments for NetworkFabricController.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_fabric_controller_args_doc}
class NetworkFabricControllerArgs {
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// As part of an update, the Infrastructure ExpressRoute CircuitID should be provided to create and Provision a NFC. This Express route is dedicated for Infrastructure services. (This is a Mandatory attribute)
  final pulumi.Input<List<ExpressRouteConnectionInformation>?>?
  infrastructureExpressRouteConnections;

  /// IPv4 Network Fabric Controller Address Space.
  final pulumi.Input<String?>? ipv4AddressSpace;

  /// IPv6 Network Fabric Controller Address Space.
  final pulumi.Input<String?>? ipv6AddressSpace;

  /// A workload management network is required for all the tenant (workload) traffic. This traffic is only dedicated for Tenant workloads which are required to access internet or any other MSFT/Public endpoints.
  final pulumi.Input<dynamic>? isWorkloadManagementNetworkEnabled;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Managed Resource Group configuration properties.
  final pulumi.Input<ManagedResourceGroupConfiguration?>?
  managedResourceGroupConfiguration;

  /// Name of the Network Fabric Controller.
  final pulumi.Input<String?>? networkFabricControllerName;

  /// Network Fabric Controller SKU.
  final pulumi.Input<dynamic>? nfcSku;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// As part of an update, the workload ExpressRoute CircuitID should be provided to create and Provision a NFC. This Express route is dedicated for Workload services. (This is a Mandatory attribute).
  final pulumi.Input<List<ExpressRouteConnectionInformation>?>?
  workloadExpressRouteConnections;

  /// Creates a new [NetworkFabricControllerArgs].
  /// [annotation] Switch configuration description.
  /// [infrastructureExpressRouteConnections] As part of an update, the Infrastructure ExpressRoute CircuitID should be provided to create and Provision a NFC. This Express route is dedicated for Infrastructure services. (This is a Mandatory attribute)
  /// [ipv4AddressSpace] IPv4 Network Fabric Controller Address Space.
  /// [ipv6AddressSpace] IPv6 Network Fabric Controller Address Space.
  /// [isWorkloadManagementNetworkEnabled] A workload management network is required for all the tenant (workload) traffic. This traffic is only dedicated for Tenant workloads which are required to access internet or any other MSFT/Public endpoints.
  /// [location] The geo-location where the resource lives
  /// [managedResourceGroupConfiguration] Managed Resource Group configuration properties.
  /// [networkFabricControllerName] Name of the Network Fabric Controller.
  /// [nfcSku] Network Fabric Controller SKU.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  /// [workloadExpressRouteConnections] As part of an update, the workload ExpressRoute CircuitID should be provided to create and Provision a NFC. This Express route is dedicated for Workload services. (This is a Mandatory attribute).
  new({
    this.annotation,
    this.infrastructureExpressRouteConnections,
    pulumi.Input<String?>? ipv4AddressSpace,
    pulumi.Input<String?>? ipv6AddressSpace,
    pulumi.Input<dynamic>? isWorkloadManagementNetworkEnabled,
    this.location,
    this.managedResourceGroupConfiguration,
    this.networkFabricControllerName,
    pulumi.Input<dynamic>? nfcSku,
    required this.resourceGroupName,
    this.tags,
    this.workloadExpressRouteConnections,
  }) : ipv4AddressSpace =
           ipv4AddressSpace ?? pulumi.Input.fromValue('10.0.0.0/19'),
       ipv6AddressSpace =
           ipv6AddressSpace ?? pulumi.Input.fromValue('FC00::/59'),
       isWorkloadManagementNetworkEnabled =
           isWorkloadManagementNetworkEnabled ?? pulumi.Input.fromValue('True'),
       nfcSku = nfcSku ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'infrastructureExpressRouteConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteConnectionInformation>,
            List<Map<String, dynamic>>
          >(
            infrastructureExpressRouteConnections,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteConnectionInformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv4AddressSpace': ?ipv4AddressSpace,
      'ipv6AddressSpace': ?ipv6AddressSpace,
      'isWorkloadManagementNetworkEnabled': ?isWorkloadManagementNetworkEnabled,
      'location': ?location,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'networkFabricControllerName': ?networkFabricControllerName,
      'nfcSku': ?nfcSku,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workloadExpressRouteConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteConnectionInformation>,
            List<Map<String, dynamic>>
          >(
            workloadExpressRouteConnections,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteConnectionInformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      infrastructureExpressRouteConnections: pulumi.decodeOptionalInput(
        map['infrastructureExpressRouteConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteConnectionInformation.fromMap,
        ),
      ),
      ipv4AddressSpace: pulumi.decodeOptionalInput(
        map['ipv4AddressSpace'],
        pulumi.decodeString,
      ),
      ipv6AddressSpace: pulumi.decodeOptionalInput(
        map['ipv6AddressSpace'],
        pulumi.decodeString,
      ),
      isWorkloadManagementNetworkEnabled: pulumi.decodeOptionalInput(
        map['isWorkloadManagementNetworkEnabled'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfiguration.fromMap,
      ),
      networkFabricControllerName: pulumi.decodeOptionalInput(
        map['networkFabricControllerName'],
        pulumi.decodeString,
      ),
      nfcSku: pulumi.decodeOptionalInput(map['nfcSku'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workloadExpressRouteConnections: pulumi.decodeOptionalInput(
        map['workloadExpressRouteConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteConnectionInformation.fromMap,
        ),
      ),
    );
  }
}
