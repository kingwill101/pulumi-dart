// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'virtual_network_subnet_properties.dart';

/// {@template pulumi_azurestackhci_virtual_network_subnet_args_doc}
/// The set of arguments for VirtualNetworkSubnet.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_virtual_network_subnet_args_doc}
class const VirtualNetworkSubnetArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The resource-specific properties for this resource.
  final pulumi.Input<VirtualNetworkSubnetProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the virtual network subnet
  final pulumi.Input<String?>? subnetName,

  /// Name of the virtual network
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkSubnetProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subnetName': ?subnetName,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualNetworkSubnetProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeOptionalInput(
        map['subnetName'],
        pulumi.decodeString,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
