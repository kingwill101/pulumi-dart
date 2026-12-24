// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_dns_settings_internal_dns.dart';
import 'zone_dns_settings_nameservers.dart';
import 'zone_dns_settings_soa.dart';

/// {@template pulumi_index_zone_dns_settings_zone_dns_settings_args_doc}
/// The set of arguments for ZoneDnsSettings.
/// {@endtemplate}
/// {@macro pulumi_index_zone_dns_settings_zone_dns_settings_args_doc}
class const ZoneDnsSettingsArgs({
  /// Whether to flatten all CNAME records in the zone. Note that, due to DNS limitations, a CNAME record at the zone apex will always be flattened.
  final pulumi.Input<bool?>? flattenAllCnames,

  /// Settings for this internal zone.
  final pulumi.Input<ZoneDnsSettingsInternalDns?>? internalDns,

  /// Whether to enable multi-provider DNS, which causes Cloudflare to activate the zone even when non-Cloudflare NS records exist, and to respect NS records at the zone apex during outbound zone transfers.
  final pulumi.Input<bool?>? multiProvider,

  /// Controls the nameservers through which the zone is available.
  final pulumi.Input<ZoneDnsSettingsNameservers?>? nameservers,

  /// The time to live (TTL) of the zone's nameserver (NS) records.
  final pulumi.Input<double?>? nsTtl,

  /// Allows a Secondary DNS zone to use (proxied) override records and CNAME flattening at the zone apex.
  final pulumi.Input<bool?>? secondaryOverrides,

  /// Components of the zone's SOA record.
  final pulumi.Input<ZoneDnsSettingsSoa?>? soa,

  /// Identifier.
  required final pulumi.Input<String> zoneId,

  /// Whether the zone mode is a regular or CDN/DNS only zone.
  /// Available values: "standard", "cdn*only", "dns*only".
  final pulumi.Input<String?>? zoneMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flattenAllCnames': ?flattenAllCnames,
      'internalDns':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneDnsSettingsInternalDns,
            Map<String, dynamic>
          >(internalDns, (value) => value.toMap()),
      'multiProvider': ?multiProvider,
      'nameservers':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneDnsSettingsNameservers,
            Map<String, dynamic>
          >(nameservers, (value) => value.toMap()),
      'nsTtl': ?nsTtl,
      'secondaryOverrides': ?secondaryOverrides,
      'soa':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneDnsSettingsSoa,
            Map<String, dynamic>
          >(soa, (value) => value.toMap()),
      'zoneId': zoneId,
      'zoneMode': ?zoneMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flattenAllCnames: pulumi.decodeOptionalInput(
        map['flattenAllCnames'],
        pulumi.decodeBool,
      ),
      internalDns: pulumi.decodeOptionalObjectInput(
        map['internalDns'],
        ZoneDnsSettingsInternalDns.fromMap,
      ),
      multiProvider: pulumi.decodeOptionalInput(
        map['multiProvider'],
        pulumi.decodeBool,
      ),
      nameservers: pulumi.decodeOptionalObjectInput(
        map['nameservers'],
        ZoneDnsSettingsNameservers.fromMap,
      ),
      nsTtl: pulumi.decodeOptionalInput(map['nsTtl'], pulumi.decodeNumber),
      secondaryOverrides: pulumi.decodeOptionalInput(
        map['secondaryOverrides'],
        pulumi.decodeBool,
      ),
      soa: pulumi.decodeOptionalObjectInput(
        map['soa'],
        ZoneDnsSettingsSoa.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
      zoneMode: pulumi.decodeOptionalInput(
        map['zoneMode'],
        pulumi.decodeString,
      ),
    );
  }
}
