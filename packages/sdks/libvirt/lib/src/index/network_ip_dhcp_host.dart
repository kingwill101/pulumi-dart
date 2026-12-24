// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_ip_dhcp_host_lease.dart';

class const NetworkIpDhcpHost({
  /// Specifies the unique identifier for a DHCP host entry.
  final pulumi.Input<String?>? id,

  /// Sets the IP address for a DHCP host entry.
  final pulumi.Input<String?>? ip,

  /// Configures lease settings for DHCP host entries.
  final pulumi.Input<NetworkIpDhcpHostLease?>? lease,

  /// Specifies the MAC address of the DHCP host.
  final pulumi.Input<String?>? mac,

  /// Defines the name for the DHCP host entry.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ip': ?ip,
      'lease':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkIpDhcpHostLease,
            Map<String, dynamic>
          >(lease, (value) => value.toMap()),
      'mac': ?mac,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      lease: pulumi.decodeOptionalObjectInput(
        map['lease'],
        NetworkIpDhcpHostLease.fromMap,
      ),
      mac: pulumi.decodeOptionalInput(map['mac'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
