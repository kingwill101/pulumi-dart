// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress.dart';
import 'ipaddress_space.dart';

/// VwanInfo for Firewall Networking
class const VwanConfiguration({
  /// IP of trust subnet for UDR
  final pulumi.Input<IPAddress?>? ipOfTrustSubnetForUdr,

  /// Network Virtual Appliance resource ID
  final pulumi.Input<String?>? networkVirtualApplianceId,

  /// Trust Subnet
  final pulumi.Input<IPAddressSpace?>? trustSubnet,

  /// Untrust Subnet
  final pulumi.Input<IPAddressSpace?>? unTrustSubnet,

  /// vHub Address
  required final pulumi.Input<IPAddressSpace> vHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipOfTrustSubnetForUdr':
          ?pulumi.Input.mapOptionalInputValue<IPAddress, Map<String, dynamic>>(
            ipOfTrustSubnetForUdr,
            (value) => value.toMap(),
          ),
      'networkVirtualApplianceId': ?networkVirtualApplianceId,
      'trustSubnet':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressSpace,
            Map<String, dynamic>
          >(trustSubnet, (value) => value.toMap()),
      'unTrustSubnet':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressSpace,
            Map<String, dynamic>
          >(unTrustSubnet, (value) => value.toMap()),
      'vHub': pulumi.Input.mapInputValue<IPAddressSpace, Map<String, dynamic>>(
        vHub,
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
      networkVirtualApplianceId: pulumi.decodeOptionalInput(
        map['networkVirtualApplianceId'],
        pulumi.decodeString,
      ),
      trustSubnet: pulumi.decodeOptionalObjectInput(
        map['trustSubnet'],
        IPAddressSpace.fromMap,
      ),
      unTrustSubnet: pulumi.decodeOptionalObjectInput(
        map['unTrustSubnet'],
        IPAddressSpace.fromMap,
      ),
      vHub: pulumi.decodeObjectInput(map['vHub'], IPAddressSpace.fromMap),
    );
  }
}
