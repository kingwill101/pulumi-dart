// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUptimeCheckIPsUptimeCheckIp({
  /// The IP address from which the Uptime check originates. This is a fully specified IP address
  /// (not an IP address range). Most IP addresses, as of this publication, are in IPv4 format; however, one should not
  /// rely on the IP addresses being in IPv4 format indefinitely, and should support interpreting this field in either
  /// IPv4 or IPv6 format.
  required final pulumi.Input<String> ipAddress,

  /// A more specific location within the region that typically encodes a particular city/town/metro
  /// (and its containing state/province or country) within the broader umbrella region category.
  required final pulumi.Input<String> location,

  /// A broad region category in which the IP address is located.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'location': location,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
