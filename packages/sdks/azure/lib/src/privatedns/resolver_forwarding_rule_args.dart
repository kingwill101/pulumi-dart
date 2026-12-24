// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resolver_forwarding_rule_target_dns_server.dart';

/// {@template pulumi_privatedns_resolver_forwarding_rule_resolver_forwarding_rule_args_doc}
/// The set of arguments for ResolverForwardingRule.
/// {@endtemplate}
/// {@macro pulumi_privatedns_resolver_forwarding_rule_resolver_forwarding_rule_args_doc}
class const ResolverForwardingRuleArgs({
  /// Specifies the ID of the Private DNS Resolver Forwarding Ruleset. Changing this forces a new Private DNS Resolver Forwarding Rule to be created.
  required final pulumi.Input<String> dnsForwardingRulesetId,

  /// Specifies the domain name for the Private DNS Resolver Forwarding Rule. Changing this forces a new Private DNS Resolver Forwarding Rule to be created.
  required final pulumi.Input<String> domainName,

  /// Specifies the state of the Private DNS Resolver Forwarding Rule. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Metadata attached to the Private DNS Resolver Forwarding Rule.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Specifies the name which should be used for this Private DNS Resolver Forwarding Rule. Changing this forces a new Private DNS Resolver Forwarding Rule to be created.
  final pulumi.Input<String?>? name,

  /// Can be specified multiple times to define multiple target DNS servers. Each `targetDnsServers` block as defined below.
  required final pulumi.Input<List<ResolverForwardingRuleTargetDnsServer>>
  targetDnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetId': dnsForwardingRulesetId,
      'domainName': domainName,
      'enabled': ?enabled,
      'metadata': ?metadata,
      'name': ?name,
      'targetDnsServers':
          pulumi.Input.mapInputValue<
            List<ResolverForwardingRuleTargetDnsServer>,
            List<Map<String, dynamic>>
          >(
            targetDnsServers,
            (value) =>
                pulumi.Input.encodeList<
                  ResolverForwardingRuleTargetDnsServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetId: pulumi.decodeInput(
        map['dnsForwardingRulesetId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      targetDnsServers: pulumi.decodeInput(
        map['targetDnsServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ResolverForwardingRuleTargetDnsServer.fromMap,
        ),
      ),
    );
  }
}
