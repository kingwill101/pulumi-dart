// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_arm_reference_response.dart';
import 'virtual_network_subnet_arm_reference_response.dart';

/// FrontendIP Configuration object for a load balancer.
class const FrontendIPConfigurationPropertiesResponse({
  /// Private IP Address that was allocated (dynamic) or is to be allocated (static) from the subnet.
  final pulumi.Input<String?>? privateIPAddress,

  /// privateIPAllocationMethod - set to Static for requesting a specific IP
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// Public IP
  final pulumi.Input<PublicIPAddressArmReferenceResponse?>? publicIPAddress,

  /// subnet - the subnet from which to allocate the private IP
  final pulumi.Input<VirtualNetworkSubnetArmReferenceResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressArmReferenceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkSubnetArmReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressArmReferenceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        VirtualNetworkSubnetArmReferenceResponse.fromMap,
      ),
    );
  }
}
