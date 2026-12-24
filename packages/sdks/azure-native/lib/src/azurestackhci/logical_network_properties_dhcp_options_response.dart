// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DhcpOptions contains an array of DNS servers available to VMs deployed in the logical network. Standard DHCP option for a subnet overrides logical network DHCP options.
class const LogicalNetworkPropertiesDhcpOptionsResponse({
  /// The list of DNS servers IP addresses.
  final pulumi.Input<List<String>?>? dnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsServers': ?dnsServers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
