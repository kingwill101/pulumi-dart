// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_response.dart';
import 'ipaddress_space_response.dart';

/// VnetInfo for Firewall Networking
class const VnetConfigurationResponse({
  /// IP of trust subnet for UDR
  final pulumi.Input<IPAddressResponse?>? ipOfTrustSubnetForUdr,

  /// Trust Subnet
  required final pulumi.Input<IPAddressSpaceResponse> trustSubnet,

  /// Untrust Subnet
  required final pulumi.Input<IPAddressSpaceResponse> unTrustSubnet,

  /// Azure Virtual Network
  required final pulumi.Input<IPAddressSpaceResponse> vnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipOfTrustSubnetForUdr':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressResponse,
            Map<String, dynamic>
          >(ipOfTrustSubnetForUdr, (value) => value.toMap()),
      'trustSubnet':
          pulumi.Input.mapInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(trustSubnet, (value) => value.toMap()),
      'unTrustSubnet':
          pulumi.Input.mapInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(unTrustSubnet, (value) => value.toMap()),
      'vnet':
          pulumi.Input.mapInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(vnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipOfTrustSubnetForUdr: pulumi.decodeOptionalObjectInput(
        map['ipOfTrustSubnetForUdr'],
        IPAddressResponse.fromMap,
      ),
      trustSubnet: pulumi.decodeObjectInput(
        map['trustSubnet'],
        IPAddressSpaceResponse.fromMap,
      ),
      unTrustSubnet: pulumi.decodeObjectInput(
        map['unTrustSubnet'],
        IPAddressSpaceResponse.fromMap,
      ),
      vnet: pulumi.decodeObjectInput(
        map['vnet'],
        IPAddressSpaceResponse.fromMap,
      ),
    );
  }
}
