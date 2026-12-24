// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterNetworkConfigHostConfig({
  /// DNS search domains.
  ///
  /// &lt;a name="nestedNetworkConfigControlPlaneV2Config"&gt;&lt;/a&gt;The `controlPlaneV2Config` block supports:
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
