import 'package:pulumi/pulumi.dart' as pulumi;

/// Ratio-based metric type. Only one of type or count_type is specified in each Metric.
enum GoogleCloudDialogflowCxV3beta1ExperimentResultMetricType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  metricUnspecified("METRIC_UNSPECIFIED"),
  containedSessionNoCallbackRate("CONTAINED_SESSION_NO_CALLBACK_RATE"),
  liveAgentHandoffRate("LIVE_AGENT_HANDOFF_RATE"),
  callbackSessionRate("CALLBACK_SESSION_RATE"),
  abandonedSessionRate("ABANDONED_SESSION_RATE"),
  sessionEndRate("SESSION_END_RATE");

  static GoogleCloudDialogflowCxV3beta1ExperimentResultMetricType fromValue(
    String value,
  ) => switch (value) {
    "METRIC_UNSPECIFIED" => .metricUnspecified,
    "CONTAINED_SESSION_NO_CALLBACK_RATE" => .containedSessionNoCallbackRate,
    "LIVE_AGENT_HANDOFF_RATE" => .liveAgentHandoffRate,
    "CALLBACK_SESSION_RATE" => .callbackSessionRate,
    "ABANDONED_SESSION_RATE" => .abandonedSessionRate,
    "SESSION_END_RATE" => .sessionEndRate,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1ExperimentResultMetricType value: $value',
    ),
  };
}
