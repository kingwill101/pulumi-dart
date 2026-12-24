// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZoneTracing.
class const GetZoneTracingResult({
  /// Up to 100 OpenTelemetry destination identifiers that receive traces.
  final List<String>? destinations,

  /// Whether Cloudflare Traces is enabled for the zone.
  final bool? enabled,

  /// Whether trace context is sent externally or across a zone boundary.
  final bool? forwardContext,

  /// Specify the zone ID.
  final String? id,

  /// Whether traces are persisted in Cloudflare.
  final bool? persist,

  /// When inbound trace context may be continued. Authenticated propagation is not supported yet.
  /// Available values: "accept", "authenticated", "reject".
  final String? propagationPolicy,

  /// The ratio of requests sampled for tracing, from 0 to 1.
  final double? samplingRatio,

  /// Specify the zone ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'enabled': ?enabled,
      'forwardContext': ?forwardContext,
      'id': ?id,
      'persist': ?persist,
      'propagationPolicy': ?propagationPolicy,
      'samplingRatio': ?samplingRatio,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptional(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      forwardContext: pulumi.decodeOptional(
        map['forwardContext'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      persist: pulumi.decodeOptional(map['persist'], pulumi.decodeBool),
      propagationPolicy: pulumi.decodeOptional(
        map['propagationPolicy'],
        pulumi.decodeString,
      ),
      samplingRatio: pulumi.decodeOptional(
        map['samplingRatio'],
        pulumi.decodeNumber,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
