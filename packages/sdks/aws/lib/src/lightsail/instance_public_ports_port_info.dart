// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePublicPortsPortInfo({
  /// Set of CIDR aliases that define access for a preconfigured range of IP addresses.
  final pulumi.Input<List<String>?>? cidrListAliases,

  /// Set of IPv4 addresses or ranges of IPv4 addresses (in CIDR notation) that are allowed to connect to an instance through the ports, and the protocol.
  final pulumi.Input<List<String>?>? cidrs,

  /// First port in a range of open ports on an instance. See [PortInfo](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_PortInfo.html) for details.
  required final pulumi.Input<int> fromPort,

  /// Set of IPv6 addresses or ranges of IPv6 addresses (in CIDR notation) that are allowed to connect to an instance through the ports, and the protocol.
  final pulumi.Input<List<String>?>? ipv6Cidrs,

  /// IP protocol name. Valid values: `tcp`, `all`, `udp`, `icmp`, `icmpv6`. See [PortInfo](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_PortInfo.html) for details.
  required final pulumi.Input<String> protocol,

  /// Last port in a range of open ports on an instance. See [PortInfo](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_PortInfo.html) for details.
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrListAliases': ?cidrListAliases,
      'cidrs': ?cidrs,
      'fromPort': fromPort,
      'ipv6Cidrs': ?ipv6Cidrs,
      'protocol': protocol,
      'toPort': toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrListAliases: pulumi.decodeOptionalInput(
        map['cidrListAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      ipv6Cidrs: pulumi.decodeOptionalInput(
        map['ipv6Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
