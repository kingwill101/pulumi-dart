// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the common parameters for all the hosts irrespective of their IP address.
class const VmwareHostConfig({
  /// DNS search domains.
  final pulumi.Input<List<String>?>? dnsSearchDomains,

  /// DNS servers.
  final pulumi.Input<List<String>?>? dnsServers,

  /// NTP servers.
  final pulumi.Input<List<String>?>? ntpServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsSearchDomains': ?dnsSearchDomains,
      'dnsServers': ?dnsServers,
      'ntpServers': ?ntpServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsSearchDomains: pulumi.decodeOptionalInput(
        map['dnsSearchDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ntpServers: pulumi.decodeOptionalInput(
        map['ntpServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
