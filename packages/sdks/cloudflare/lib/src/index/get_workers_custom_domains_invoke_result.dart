// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_custom_domains_result.dart';

/// Result data returned by getWorkersCustomDomains.
class const GetWorkersCustomDomainsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Whether the configured hostname is routable for the domain.
  final bool? enabled,

  /// Worker environment associated with the domain.
  final String? environment,

  /// Hostname of the domain.
  final String? hostname,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Whether previews are routable for the domain.
  final bool? previewsEnabled,

  /// The items returned by the data source
  final List<GetWorkersCustomDomainsResult>? results,

  /// Name of the Worker associated with the domain.
  final String? service,

  /// ID of the zone containing the domain hostname.
  final String? zoneId,

  /// Name of the zone containing the domain hostname.
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enabled': ?enabled,
      'environment': ?environment,
      'hostname': ?hostname,
      'maxItems': ?maxItems,
      'previewsEnabled': ?previewsEnabled,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkersCustomDomainsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'service': ?service,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      previewsEnabled: pulumi.decodeOptional(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersCustomDomainsResult.fromMap,
        ),
      ),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
