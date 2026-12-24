// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceWaitForIp({
  /// CIDR network prefix to wait for (e.g. `"0.0.0.0/0"` for any IPv4, `"::/0"` for any IPv6). If omitted, any address satisfies the wait. Matching is by CIDR membership only; loopback and link-local addresses are not excluded (127.0.0.1 matches 0.0.0.0/0). To wait for a routable address, specify your subnet.
  final pulumi.Input<String?>? network,

  /// Source to query for IP addresses: 'lease', 'agent', or 'any'. Default: 'any'.
  final pulumi.Input<String?>? source,

  /// Maximum time to wait for IP address in seconds. Default: 300.
  final pulumi.Input<double?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': ?network,
      'source': ?source,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeNumber),
    );
  }
}
