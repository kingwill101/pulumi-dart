// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_virtual_network_appliance_response.dart';
import 'subnet_response.dart';

/// IP configuration.
class const IPConfigurationVirtualNetworkApplianceResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// The private IP address allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The provisioning state of the IP configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the public IP resource.
  final pulumi.Input<PublicIPAddressVirtualNetworkApplianceResponse?>?
  publicIPAddress,

  /// The reference to the subnet resource.
  final pulumi.Input<SubnetResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressVirtualNetworkApplianceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
    );
  }
}
