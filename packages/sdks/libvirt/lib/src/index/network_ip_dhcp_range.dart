// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_ip_dhcp_range_lease.dart';

class const NetworkIpDhcpRange({
  /// Sets the end IP address of the DHCP allocation range.
  final pulumi.Input<String?>? end,

  /// Configures lease settings for DHCP host entries.
  final pulumi.Input<NetworkIpDhcpRangeLease?>? lease,

  /// Sets the start IP address of the DHCP allocation range.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'lease':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkIpDhcpRangeLease,
            Map<String, dynamic>
          >(lease, (value) => value.toMap()),
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      lease: pulumi.decodeOptionalObjectInput(
        map['lease'],
        NetworkIpDhcpRangeLease.fromMap,
      ),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
