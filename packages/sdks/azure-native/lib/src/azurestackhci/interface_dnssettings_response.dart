// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS Settings of the interface
class const InterfaceDNSSettingsResponse({
  /// List of DNS server IP Addresses for the interface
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
