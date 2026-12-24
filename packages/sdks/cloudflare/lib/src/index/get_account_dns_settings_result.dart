// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_zone_defaults.dart';

/// Result data returned by getAccountDnsSettings.
class const GetAccountDnsSettingsResult({
  /// Identifier.
  final String? accountId,

  /// When enabled, forces all proxied DNS records in the account to behave as DNS-only at the edge, regardless of each record's individual proxy setting. Note that this account-level override does not modify the records themselves; it only affects how they are served at the edge. See more on [Enforce DNS-only](https://developers.cloudflare.com/dns/proxy-status/enforce-dns-only).
  final bool? enforceDnsOnly,

  /// Default settings for new zones created in this account.
  final GetAccountDnsSettingsZoneDefaults? zoneDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enforceDnsOnly': ?enforceDnsOnly,
      'zoneDefaults': ?zoneDefaults?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      enforceDnsOnly: pulumi.decodeOptional(
        map['enforceDnsOnly'],
        pulumi.decodeBool,
      ),
      zoneDefaults: pulumi.decodeNullableObject(
        map['zoneDefaults'],
        GetAccountDnsSettingsZoneDefaults.fromMap,
      ),
    );
  }
}
