// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zone_tracing_get_zone_tracing_args_doc}
/// Arguments for getZoneTracing.
/// {@endtemplate}
/// {@macro pulumi_index_get_zone_tracing_get_zone_tracing_args_doc}
class const GetZoneTracingArgs({
  /// Specify the zone ID.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
