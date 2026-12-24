// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a server to forward the DNS queries to.
class TargetDnsServerResponse {
  /// DNS server IP address.
  final pulumi.Input<String> ipAddress;

  /// DNS server port.
  final pulumi.Input<int?>? port;

  /// Creates a new [TargetDnsServerResponse].
  /// [ipAddress] DNS server IP address.
  /// [port] DNS server port.
  new({required this.ipAddress, pulumi.Input<int?>? port})
    : port = port ?? pulumi.Input.fromValue(53);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
