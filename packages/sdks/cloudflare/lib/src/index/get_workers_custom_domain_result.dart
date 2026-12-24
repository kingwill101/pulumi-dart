// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_custom_domain_filter.dart';

/// Result data returned by getWorkersCustomDomain.
class const GetWorkersCustomDomainResult({
  /// Identifier.
  final String? accountId,

  /// ID of the TLS certificate issued for the domain.
  final String? certId,

  /// ID of the domain.
  final String? domainId,

  /// Whether the configured hostname is routable for the domain. If disabled, then requests to the configured hostname will not be routed to the configured Worker. If disabled, then preview routing must be enabled, and only subdomains of the configured hostname will be routable.
  final bool? enabled,

  /// Worker environment associated with the domain.
  final String? environment,
  final GetWorkersCustomDomainFilter? filter,

  /// Hostname of the domain. Can be either the zone apex or a subdomain of the zone. Requests to this hostname will be routed to the configured Worker.
  final String? hostname,

  /// ID of the domain.
  final String? id,

  /// Whether previews are routable for the domain. If enabled, previews will be routable as subdomains of the configured hostname. For example, if the configured hostname is `app.example.com`, then requests to `my-feature.app.example.com` will be routed to the preview with slug `my-feature`, if such a preview exists. If preview routing is disabled, then hostname routing must be enabled.
  final bool? previewsEnabled,

  /// Name of the Worker associated with the domain. Requests to the configured hostname will be routed to this Worker.
  final String? service,

  /// ID of the zone containing the domain hostname.
  final String? zoneId,

  /// Name of the zone containing the domain hostname.
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certId': ?certId,
      'domainId': ?domainId,
      'enabled': ?enabled,
      'environment': ?environment,
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'id': ?id,
      'previewsEnabled': ?previewsEnabled,
      'service': ?service,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      certId: pulumi.decodeOptional(map['certId'], pulumi.decodeString),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWorkersCustomDomainFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      previewsEnabled: pulumi.decodeOptional(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
