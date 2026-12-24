// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_firewall_attack_mitigation.dart';

/// Result data returned by getDnsFirewall.
class const GetDnsFirewallResult({
  /// Identifier.
  final String? accountId,

  /// Attack mitigation settings
  final GetDnsFirewallAttackMitigation? attackMitigation,

  /// Whether to refuse to answer queries for the ANY type
  final bool? deprecateAnyRequests,

  /// Identifier.
  final String? dnsFirewallId,
  final List<String>? dnsFirewallIps,

  /// Whether to forward client IP (resolver) subnet if no EDNS Client Subnet is sent
  final bool? ecsFallback,

  /// Identifier.
  final String? id,

  /// By default, Cloudflare attempts to cache responses for as long as
  /// indicated by the TTL received from upstream nameservers. This setting
  /// sets an upper bound on this duration. For caching purposes, higher TTLs
  /// will be decreased to the maximum value defined by this setting.
  final double? maximumCacheTtl,
  final double? minimumCacheTtl,
  final String? modifiedOn,
  final String? name,
  final double? negativeCacheTtl,
  final double? ratelimit,
  final double? retries,
  final List<String>? upstreamIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'attackMitigation': ?attackMitigation?.toMap(),
      'deprecateAnyRequests': ?deprecateAnyRequests,
      'dnsFirewallId': ?dnsFirewallId,
      'dnsFirewallIps': ?dnsFirewallIps,
      'ecsFallback': ?ecsFallback,
      'id': ?id,
      'maximumCacheTtl': ?maximumCacheTtl,
      'minimumCacheTtl': ?minimumCacheTtl,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'negativeCacheTtl': ?negativeCacheTtl,
      'ratelimit': ?ratelimit,
      'retries': ?retries,
      'upstreamIps': ?upstreamIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      attackMitigation: pulumi.decodeNullableObject(
        map['attackMitigation'],
        GetDnsFirewallAttackMitigation.fromMap,
      ),
      deprecateAnyRequests: pulumi.decodeOptional(
        map['deprecateAnyRequests'],
        pulumi.decodeBool,
      ),
      dnsFirewallId: pulumi.decodeOptional(
        map['dnsFirewallId'],
        pulumi.decodeString,
      ),
      dnsFirewallIps: pulumi.decodeOptional(
        map['dnsFirewallIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ecsFallback: pulumi.decodeOptional(map['ecsFallback'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maximumCacheTtl: pulumi.decodeOptional(
        map['maximumCacheTtl'],
        pulumi.decodeNumber,
      ),
      minimumCacheTtl: pulumi.decodeOptional(
        map['minimumCacheTtl'],
        pulumi.decodeNumber,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      negativeCacheTtl: pulumi.decodeOptional(
        map['negativeCacheTtl'],
        pulumi.decodeNumber,
      ),
      ratelimit: pulumi.decodeOptional(map['ratelimit'], pulumi.decodeNumber),
      retries: pulumi.decodeOptional(map['retries'], pulumi.decodeNumber),
      upstreamIps: pulumi.decodeOptional(
        map['upstreamIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
