// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_forwarding_rule_target_dns_server.dart';

/// Result data returned by getResolverForwardingRule.
class const GetResolverForwardingRuleResult({
  final String? dnsForwardingRulesetId,

  /// The domain name for the Private DNS Resolver Forwarding Rule.
  final String? domainName,

  /// Is the Private DNS Resolver Forwarding Rule enabled?
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The metadata attached to the Private DNS Resolver Forwarding Rule.
  final Map<String, String>? metadata,
  final String? name,

  /// A list of `targetDnsServers` block as defined below.
  final List<GetResolverForwardingRuleTargetDnsServer>? targetDnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetId': ?dnsForwardingRulesetId,
      'domainName': ?domainName,
      'enabled': ?enabled,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'targetDnsServers': ?switch (targetDnsServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResolverForwardingRuleTargetDnsServer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetId: pulumi.decodeOptional(
        map['dnsForwardingRulesetId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      targetDnsServers: pulumi.decodeOptional(
        map['targetDnsServers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResolverForwardingRuleTargetDnsServer.fromMap,
        ),
      ),
    );
  }
}
