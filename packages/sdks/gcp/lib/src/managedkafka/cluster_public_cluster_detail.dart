// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterPublicClusterDetail({
  /// (Output)
  /// DNS discovery records that resolve to all of the external IP addresses associated with the public cluster.
  final pulumi.Input<List<String>?>? discoveryDnsRecords,

  /// (Output)
  /// All of the external IP addresses associated with the public cluster used for configuring egress firewall rules to a public cluster.
  final pulumi.Input<List<String>?>? externalIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryDnsRecords': ?discoveryDnsRecords,
      'externalIpAddresses': ?externalIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryDnsRecords: pulumi.decodeOptionalInput(
        map['discoveryDnsRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalIpAddresses: pulumi.decodeOptionalInput(
        map['externalIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
