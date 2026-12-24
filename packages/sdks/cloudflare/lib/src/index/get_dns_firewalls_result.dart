// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_firewalls_result_attack_mitigation.dart';

class const GetDnsFirewallsResult({
  /// Attack mitigation settings
  required final pulumi.Input<GetDnsFirewallsResultAttackMitigation>
  attackMitigation,

  /// Whether to refuse to answer queries for the ANY type
  required final pulumi.Input<bool> deprecateAnyRequests,
  required final pulumi.Input<List<String>> dnsFirewallIps,

  /// Whether to forward client IP (resolver) subnet if no EDNS Client Subnet is sent
  required final pulumi.Input<bool> ecsFallback,

  /// Identifier.
  required final pulumi.Input<String> id,

  /// By default, Cloudflare attempts to cache responses for as long as
  /// indicated by the TTL received from upstream nameservers. This setting
  /// sets an upper bound on this duration. For caching purposes, higher TTLs
  /// will be decreased to the maximum value defined by this setting.
  required final pulumi.Input<double> maximumCacheTtl,

  /// By default, Cloudflare attempts to cache responses for as long as
  /// indicated by the TTL received from upstream nameservers. This setting
  /// sets a lower bound on this duration. For caching purposes, lower TTLs
  /// will be increased to the minimum value defined by this setting.
  ///
  /// This setting does not affect the TTL value in the DNS response
  /// Cloudflare returns to clients. Cloudflare will always forward the TTL
  /// value received from upstream nameservers.
  ///
  /// Note that, even with this setting, there is no guarantee that a
  /// response will be cached for at least the specified duration. Cached
  /// responses may be removed earlier for capacity or other operational
  /// reasons.
  required final pulumi.Input<double> minimumCacheTtl,

  /// Last modification of DNS Firewall cluster
  required final pulumi.Input<String> modifiedOn,

  /// DNS Firewall cluster name
  required final pulumi.Input<String> name,

  /// This setting controls how long DNS Firewall should cache negative
  /// responses (e.g., NXDOMAIN) from the upstream servers.
  ///
  /// This setting does not affect the TTL value in the DNS response
  /// Cloudflare returns to clients. Cloudflare will always forward the TTL
  /// value received from upstream nameservers.
  required final pulumi.Input<double> negativeCacheTtl,

  /// Maximum number of DNS queries per second that will be forwarded to your upstream nameservers. The limit is enforced per server, where each server receives a fraction of the configured value. The actual aggregate rate for a data center may vary depending on how many servers are present. Responses served from cache do not count toward this limit. Set to null to disable rate limiting.
  required final pulumi.Input<double> ratelimit,

  /// Number of retries for fetching DNS responses from upstream nameservers (not counting the initial attempt)
  required final pulumi.Input<double> retries,
  required final pulumi.Input<List<String>> upstreamIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackMitigation':
          pulumi.Input.mapInputValue<
            GetDnsFirewallsResultAttackMitigation,
            Map<String, dynamic>
          >(attackMitigation, (value) => value.toMap()),
      'deprecateAnyRequests': deprecateAnyRequests,
      'dnsFirewallIps': dnsFirewallIps,
      'ecsFallback': ecsFallback,
      'id': id,
      'maximumCacheTtl': maximumCacheTtl,
      'minimumCacheTtl': minimumCacheTtl,
      'modifiedOn': modifiedOn,
      'name': name,
      'negativeCacheTtl': negativeCacheTtl,
      'ratelimit': ratelimit,
      'retries': retries,
      'upstreamIps': upstreamIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackMitigation: pulumi.decodeObjectInput(
        map['attackMitigation'],
        GetDnsFirewallsResultAttackMitigation.fromMap,
      ),
      deprecateAnyRequests: pulumi.decodeInput(
        map['deprecateAnyRequests'],
        pulumi.decodeBool,
      ),
      dnsFirewallIps: pulumi.decodeInput(
        map['dnsFirewallIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ecsFallback: pulumi.decodeInput(map['ecsFallback'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      maximumCacheTtl: pulumi.decodeInput(
        map['maximumCacheTtl'],
        pulumi.decodeNumber,
      ),
      minimumCacheTtl: pulumi.decodeInput(
        map['minimumCacheTtl'],
        pulumi.decodeNumber,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      negativeCacheTtl: pulumi.decodeInput(
        map['negativeCacheTtl'],
        pulumi.decodeNumber,
      ),
      ratelimit: pulumi.decodeInput(map['ratelimit'], pulumi.decodeNumber),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeNumber),
      upstreamIps: pulumi.decodeInput(
        map['upstreamIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
