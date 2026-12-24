// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultObservabilityTraces({
  /// A list of destinations where traces will be exported to.
  required final pulumi.Input<List<String>> destinations,

  /// Whether traces are enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  required final pulumi.Input<double> headSamplingRate,

  /// Whether trace persistence is enabled for the Worker.
  required final pulumi.Input<bool> persist,

  /// Controls how inbound trace context (traceparent/tracestate) headers on incoming requests are handled. "authenticated" honors inbound trace context only when accompanied by a valid trace auth token. "accept" unconditionally accepts inbound trace context. Requires the trace propagation feature to be enabled. Returns null when the trace propagation feature is not enabled for the account.
  /// Available values: "authenticated", "accept".
  required final pulumi.Input<String> propagationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'persist': persist,
      'propagationPolicy': propagationPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      persist: pulumi.decodeInput(map['persist'], pulumi.decodeBool),
      propagationPolicy: pulumi.decodeInput(
        map['propagationPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
