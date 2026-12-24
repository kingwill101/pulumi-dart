// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SiteDnsConfigResponse({
  /// Alternate DNS server to be used by apps. This property replicates the WEBSITE_DNS_ALT_SERVER app setting.
  final pulumi.Input<String?>? dnsAltServer,

  /// Indicates that sites using Virtual network custom DNS servers are still sorting the list of DNS servers. Read-Only.
  required final pulumi.Input<bool> dnsLegacySortOrder,

  /// Custom time for DNS to be cached in seconds. Allowed range: 0-60. Default is 30 seconds. 0 means caching disabled.
  final pulumi.Input<int?>? dnsMaxCacheTimeout,

  /// Total number of retries for dns lookup. Allowed range: 1-5. Default is 3.
  final pulumi.Input<int?>? dnsRetryAttemptCount,

  /// Timeout for a single dns lookup in seconds. Allowed range: 1-30. Default is 3.
  final pulumi.Input<int?>? dnsRetryAttemptTimeout,

  /// List of custom DNS servers to be used by an app for lookups. Maximum 5 dns servers can be set.
  final pulumi.Input<List<String>?>? dnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsAltServer': ?dnsAltServer,
      'dnsLegacySortOrder': dnsLegacySortOrder,
      'dnsMaxCacheTimeout': ?dnsMaxCacheTimeout,
      'dnsRetryAttemptCount': ?dnsRetryAttemptCount,
      'dnsRetryAttemptTimeout': ?dnsRetryAttemptTimeout,
      'dnsServers': ?dnsServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsAltServer: pulumi.decodeOptionalInput(
        map['dnsAltServer'],
        pulumi.decodeString,
      ),
      dnsLegacySortOrder: pulumi.decodeInput(
        map['dnsLegacySortOrder'],
        pulumi.decodeBool,
      ),
      dnsMaxCacheTimeout: pulumi.decodeOptionalInput(
        map['dnsMaxCacheTimeout'],
        pulumi.decodeInt,
      ),
      dnsRetryAttemptCount: pulumi.decodeOptionalInput(
        map['dnsRetryAttemptCount'],
        pulumi.decodeInt,
      ),
      dnsRetryAttemptTimeout: pulumi.decodeOptionalInput(
        map['dnsRetryAttemptTimeout'],
        pulumi.decodeInt,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
