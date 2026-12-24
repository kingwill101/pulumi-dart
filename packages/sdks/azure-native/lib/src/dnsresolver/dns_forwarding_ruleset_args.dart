// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_dns_forwarding_ruleset_args_doc}
/// The set of arguments for DnsForwardingRuleset.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_forwarding_ruleset_args_doc}
class const DnsForwardingRulesetArgs({
  /// The name of the DNS forwarding ruleset.
  final pulumi.Input<String?>? dnsForwardingRulesetName,

  /// The reference to the DNS resolver outbound endpoints that are used to route DNS queries matching the forwarding rules in the ruleset to the target DNS servers.
  required final pulumi.Input<List<SubResource>> dnsResolverOutboundEndpoints,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetName': ?dnsForwardingRulesetName,
      'dnsResolverOutboundEndpoints':
          pulumi.Input.mapInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            dnsResolverOutboundEndpoints,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetName: pulumi.decodeOptionalInput(
        map['dnsForwardingRulesetName'],
        pulumi.decodeString,
      ),
      dnsResolverOutboundEndpoints: pulumi.decodeInput(
        map['dnsResolverOutboundEndpoints'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
