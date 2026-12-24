// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress.dart';
import 'ipaddress_space.dart';

/// VnetInfo for Firewall Networking
class const VnetConfiguration({
  /// IP of trust subnet for UDR
  final pulumi.Input<IPAddress?>? ipOfTrustSubnetForUdr,

  /// Trust Subnet
  required final pulumi.Input<IPAddressSpace> trustSubnet,

  /// Untrust Subnet
  required final pulumi.Input<IPAddressSpace> unTrustSubnet,

  /// Azure Virtual Network
  required final pulumi.Input<IPAddressSpace> vnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipOfTrustSubnetForUdr':
          ?pulumi.Input.mapOptionalInputValue<IPAddress, Map<String, dynamic>>(
            ipOfTrustSubnetForUdr,
            (value) => value.toMap(),
          ),
      'trustSubnet':
          pulumi.Input.mapInputValue<IPAddressSpace, Map<String, dynamic>>(
            trustSubnet,
            (value) => value.toMap(),
          ),
      'unTrustSubnet':
          pulumi.Input.mapInputValue<IPAddressSpace, Map<String, dynamic>>(
            unTrustSubnet,
            (value) => value.toMap(),
          ),
      'vnet': pulumi.Input.mapInputValue<IPAddressSpace, Map<String, dynamic>>(
        vnet,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipOfTrustSubnetForUdr: pulumi.decodeOptionalObjectInput(
        map['ipOfTrustSubnetForUdr'],
        IPAddress.fromMap,
      ),
      trustSubnet: pulumi.decodeObjectInput(
        map['trustSubnet'],
        IPAddressSpace.fromMap,
      ),
      unTrustSubnet: pulumi.decodeObjectInput(
        map['unTrustSubnet'],
        IPAddressSpace.fromMap,
      ),
      vnet: pulumi.decodeObjectInput(map['vnet'], IPAddressSpace.fromMap),
    );
  }
}
