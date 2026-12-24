// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkDnsForwarder({
  /// Sets the address for each DNS forwarder, defining where to direct DNS queries.
  final pulumi.Input<String?>? addr,

  /// Configures the domain associated with each DNS forwarder, specifying the context for resolution.
  final pulumi.Input<String?>? domain,

  /// Specifies the port number associated with the SRV record.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addr': ?addr, 'domain': ?domain, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addr: pulumi.decodeOptionalInput(map['addr'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
