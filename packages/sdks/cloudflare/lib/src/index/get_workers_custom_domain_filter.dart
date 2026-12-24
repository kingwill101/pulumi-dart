// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersCustomDomainFilter({
  /// Whether the configured hostname is routable for the domain.
  final pulumi.Input<bool?>? enabled,

  /// Worker environment associated with the domain.
  final pulumi.Input<String?>? environment,

  /// Hostname of the domain.
  final pulumi.Input<String?>? hostname,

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
