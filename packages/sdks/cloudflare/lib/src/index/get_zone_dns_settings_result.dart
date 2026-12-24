// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_dns_settings_internal_dns.dart';
import 'get_zone_dns_settings_nameservers.dart';
import 'get_zone_dns_settings_soa.dart';

/// Result data returned by getZoneDnsSettings.
class const GetZoneDnsSettingsResult({
  /// Whether to flatten all CNAME records in the zone. Note that, due to DNS limitations, a CNAME record at the zone apex will always be flattened.
  final bool? flattenAllCnames,

  /// Settings for this internal zone.
  final GetZoneDnsSettingsInternalDns? internalDns,

  /// Whether to enable multi-provider DNS, which causes Cloudflare to activate the zone even when non-Cloudflare NS records exist, and to respect NS records at the zone apex during outbound zone transfers.
  final bool? multiProvider,

  /// Controls the nameservers through which the zone is available.
  final GetZoneDnsSettingsNameservers? nameservers,

  /// The time to live (TTL) of the zone's nameserver (NS) records.
  final double? nsTtl,

  /// Allows a Secondary DNS zone to use (proxied) override records and CNAME flattening at the zone apex.
  final bool? secondaryOverrides,

  /// Components of the zone's SOA record.
  final GetZoneDnsSettingsSoa? soa,

  /// Identifier.
  final String? zoneId,

  /// Whether the zone mode is a regular or CDN/DNS only zone.
  /// Available values: "standard", "cdn*only", "dns*only".
  final String? zoneMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flattenAllCnames': ?flattenAllCnames,
      'internalDns': ?internalDns?.toMap(),
      'multiProvider': ?multiProvider,
      'nameservers': ?nameservers?.toMap(),
      'nsTtl': ?nsTtl,
      'secondaryOverrides': ?secondaryOverrides,
      'soa': ?soa?.toMap(),
      'zoneId': ?zoneId,
      'zoneMode': ?zoneMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flattenAllCnames: pulumi.decodeOptional(
        map['flattenAllCnames'],
        pulumi.decodeBool,
      ),
      internalDns: pulumi.decodeNullableObject(
        map['internalDns'],
        GetZoneDnsSettingsInternalDns.fromMap,
      ),
      multiProvider: pulumi.decodeOptional(
        map['multiProvider'],
        pulumi.decodeBool,
      ),
      nameservers: pulumi.decodeNullableObject(
        map['nameservers'],
        GetZoneDnsSettingsNameservers.fromMap,
      ),
      nsTtl: pulumi.decodeOptional(map['nsTtl'], pulumi.decodeNumber),
      secondaryOverrides: pulumi.decodeOptional(
        map['secondaryOverrides'],
        pulumi.decodeBool,
      ),
      soa: pulumi.decodeNullableObject(
        map['soa'],
        GetZoneDnsSettingsSoa.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneMode: pulumi.decodeOptional(map['zoneMode'], pulumi.decodeString),
    );
  }
}
