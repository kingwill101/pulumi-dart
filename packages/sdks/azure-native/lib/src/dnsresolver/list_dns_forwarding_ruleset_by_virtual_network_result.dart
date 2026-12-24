// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_dns_forwarding_ruleset_response.dart';

/// Result data returned by listDnsForwardingRulesetByVirtualNetwork.
class const ListDnsForwardingRulesetByVirtualNetworkResult({
  /// The continuation token for the next page of results.
  final String? nextLink,

  /// Enumeration of the Virtual Network DNS Forwarding Ruleset.
  final List<VirtualNetworkDnsForwardingRulesetResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkDnsForwardingRulesetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkDnsForwardingRulesetResponse.fromMap,
        ),
      ),
    );
  }
}
