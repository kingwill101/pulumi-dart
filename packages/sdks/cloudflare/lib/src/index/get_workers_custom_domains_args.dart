// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_custom_domains_get_workers_custom_domains_args_doc}
/// Arguments for getWorkersCustomDomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_custom_domains_get_workers_custom_domains_args_doc}
class const GetWorkersCustomDomainsArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Whether the configured hostname is routable for the domain.
  final pulumi.Input<bool?>? enabled,

  /// Worker environment associated with the domain.
  final pulumi.Input<String?>? environment,

  /// Hostname of the domain.
  final pulumi.Input<String?>? hostname,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Whether previews are routable for the domain.
  final pulumi.Input<bool?>? previewsEnabled,

  /// Name of the Worker associated with the domain.
  final pulumi.Input<String?>? service,

  /// ID of the zone containing the domain hostname.
  final pulumi.Input<String?>? zoneId,

  /// Name of the zone containing the domain hostname.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'enabled': ?enabled,
      'environment': ?environment,
      'hostname': ?hostname,
      'maxItems': ?maxItems,
      'previewsEnabled': ?previewsEnabled,
      'service': ?service,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      previewsEnabled: pulumi.decodeOptionalInput(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
