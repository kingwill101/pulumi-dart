// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkersCustomDomain resources.
class const WorkersCustomDomainState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// ID of the TLS certificate issued for the domain.
  final pulumi.Input<String?>? certId,

  /// Whether the configured hostname is routable for the domain. If disabled, then requests to the configured hostname will not be routed to the configured Worker. If disabled, then preview routing must be enabled, and only subdomains of the configured hostname will be routable.
  final pulumi.Input<bool?>? enabled,

  /// Worker environment associated with the domain.
  final pulumi.Input<String?>? environment,

  /// Hostname of the domain. Can be either the zone apex or a subdomain of the zone. Requests to this hostname will be routed to the configured Worker.
  final pulumi.Input<String?>? hostname,

  /// Whether previews are routable for the domain. If enabled, previews will be routable as subdomains of the configured hostname. For example, if the configured hostname is `app.example.com`, then requests to `my-feature.app.example.com` will be routed to the preview with slug `my-feature`, if such a preview exists. If preview routing is disabled, then hostname routing must be enabled.
  final pulumi.Input<bool?>? previewsEnabled,

  /// Name of the Worker associated with the domain. Requests to the configured hostname will be routed to this Worker.
  final pulumi.Input<String?>? service,

  /// ID of the zone containing the domain hostname.
  final pulumi.Input<String?>? zoneId,

  /// Name of the zone containing the domain hostname.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certId': ?certId,
      'enabled': ?enabled,
      'environment': ?environment,
      'hostname': ?hostname,
      'previewsEnabled': ?previewsEnabled,
      'service': ?service,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      certId: pulumi.decodeOptionalInput(map['certId'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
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
