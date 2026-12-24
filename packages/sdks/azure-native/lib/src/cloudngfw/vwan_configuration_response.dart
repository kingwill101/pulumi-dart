// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_response.dart';
import 'ipaddress_space_response.dart';

/// VwanInfo for Firewall Networking
class const VwanConfigurationResponse({
  /// IP of trust subnet for UDR
  final pulumi.Input<IPAddressResponse?>? ipOfTrustSubnetForUdr,

  /// Network Virtual Appliance resource ID
  final pulumi.Input<String?>? networkVirtualApplianceId,

  /// Trust Subnet
  final pulumi.Input<IPAddressSpaceResponse?>? trustSubnet,

  /// Untrust Subnet
  final pulumi.Input<IPAddressSpaceResponse?>? unTrustSubnet,

  /// vHub Address
  required final pulumi.Input<IPAddressSpaceResponse> vHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipOfTrustSubnetForUdr':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressResponse,
            Map<String, dynamic>
          >(ipOfTrustSubnetForUdr, (value) => value.toMap()),
      'networkVirtualApplianceId': ?networkVirtualApplianceId,
      'trustSubnet':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(trustSubnet, (value) => value.toMap()),
      'unTrustSubnet':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(unTrustSubnet, (value) => value.toMap()),
      'vHub':
          pulumi.Input.mapInputValue<
            IPAddressSpaceResponse,
            Map<String, dynamic>
          >(vHub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipOfTrustSubnetForUdr: pulumi.decodeOptionalObjectInput(
        map['ipOfTrustSubnetForUdr'],
        IPAddressResponse.fromMap,
      ),
      networkVirtualApplianceId: pulumi.decodeOptionalInput(
        map['networkVirtualApplianceId'],
        pulumi.decodeString,
      ),
      trustSubnet: pulumi.decodeOptionalObjectInput(
        map['trustSubnet'],
        IPAddressSpaceResponse.fromMap,
      ),
      unTrustSubnet: pulumi.decodeOptionalObjectInput(
        map['unTrustSubnet'],
        IPAddressSpaceResponse.fromMap,
      ),
      vHub: pulumi.decodeObjectInput(
        map['vHub'],
        IPAddressSpaceResponse.fromMap,
      ),
    );
  }
}
