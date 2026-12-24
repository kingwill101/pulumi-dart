// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zone_tracing_zone_tracing_args_doc}
/// The set of arguments for ZoneTracing.
/// {@endtemplate}
/// {@macro pulumi_index_zone_tracing_zone_tracing_args_doc}
class const ZoneTracingArgs({
  /// Up to 100 OpenTelemetry destination identifiers that receive traces.
  final pulumi.Input<List<String>?>? destinations,

  /// Whether Cloudflare Traces is enabled for the zone.
  final pulumi.Input<bool?>? enabled,

  /// Whether trace context is sent externally or across a zone boundary.
  final pulumi.Input<bool?>? forwardContext,

  /// Whether traces are persisted in Cloudflare.
  final pulumi.Input<bool?>? persist,

  /// When inbound trace context may be continued. Authenticated propagation is not supported yet.
  /// Available values: "accept", "authenticated", "reject".
  final pulumi.Input<String?>? propagationPolicy,

  /// The ratio of requests sampled for tracing, from 0 to 1.
  final pulumi.Input<double?>? samplingRatio,

  /// Specify the zone ID.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'enabled': ?enabled,
      'forwardContext': ?forwardContext,
      'persist': ?persist,
      'propagationPolicy': ?propagationPolicy,
      'samplingRatio': ?samplingRatio,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      forwardContext: pulumi.decodeOptionalInput(
        map['forwardContext'],
        pulumi.decodeBool,
      ),
      persist: pulumi.decodeOptionalInput(map['persist'], pulumi.decodeBool),
      propagationPolicy: pulumi.decodeOptionalInput(
        map['propagationPolicy'],
        pulumi.decodeString,
      ),
      samplingRatio: pulumi.decodeOptionalInput(
        map['samplingRatio'],
        pulumi.decodeNumber,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
