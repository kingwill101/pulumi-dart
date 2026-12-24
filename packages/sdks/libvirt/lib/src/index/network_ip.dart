// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_ip_dhcp.dart';
import 'network_ip_tftp.dart';

class const NetworkIp({
  /// Sets the specific IP address for the associated configuration.
  final pulumi.Input<String?>? address,

  /// Enables and configures DHCP settings for the network.
  final pulumi.Input<NetworkIpDhcp?>? dhcp,

  /// Determines the IP family (IPv4 or IPv6) for the network configuration.
  final pulumi.Input<String?>? family,

  /// Configures the local pointer for the IP address, used in DNS resolution.
  final pulumi.Input<String?>? localPtr,

  /// Specifies the subnet mask for the IP address configuration.
  final pulumi.Input<String?>? netmask,

  /// Sets the prefix length for CIDR notation in the network's IP configuration.
  final pulumi.Input<double?>? prefix,

  /// Configures TFTP settings for the network.
  final pulumi.Input<NetworkIpTftp?>? tftp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'dhcp':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkIpDhcp,
            Map<String, dynamic>
          >(dhcp, (value) => value.toMap()),
      'family': ?family,
      'localPtr': ?localPtr,
      'netmask': ?netmask,
      'prefix': ?prefix,
      'tftp':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkIpTftp,
            Map<String, dynamic>
          >(tftp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      dhcp: pulumi.decodeOptionalObjectInput(
        map['dhcp'],
        NetworkIpDhcp.fromMap,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      localPtr: pulumi.decodeOptionalInput(
        map['localPtr'],
        pulumi.decodeString,
      ),
      netmask: pulumi.decodeOptionalInput(map['netmask'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeNumber),
      tftp: pulumi.decodeOptionalObjectInput(
        map['tftp'],
        NetworkIpTftp.fromMap,
      ),
    );
  }
}
