// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_dns_settings_zone_defaults.dart';

/// {@template pulumi_index_account_dns_settings_account_dns_settings_args_doc}
/// The set of arguments for AccountDnsSettings.
/// {@endtemplate}
/// {@macro pulumi_index_account_dns_settings_account_dns_settings_args_doc}
class const AccountDnsSettingsArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// When enabled, forces all proxied DNS records in the account to behave as DNS-only at the edge, regardless of each record's individual proxy setting. Note that this account-level override does not modify the records themselves; it only affects how they are served at the edge. See more on [Enforce DNS-only](https://developers.cloudflare.com/dns/proxy-status/enforce-dns-only).
  final pulumi.Input<bool?>? enforceDnsOnly,

  /// Default settings for new zones created in this account.
  final pulumi.Input<AccountDnsSettingsZoneDefaults?>? zoneDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'enforceDnsOnly': ?enforceDnsOnly,
      'zoneDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            AccountDnsSettingsZoneDefaults,
            Map<String, dynamic>
          >(zoneDefaults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      enforceDnsOnly: pulumi.decodeOptionalInput(
        map['enforceDnsOnly'],
        pulumi.decodeBool,
      ),
      zoneDefaults: pulumi.decodeOptionalObjectInput(
        map['zoneDefaults'],
        AccountDnsSettingsZoneDefaults.fromMap,
      ),
    );
  }
}
