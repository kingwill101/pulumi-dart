import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the metric records instantaneous values, changes to a value, etc. Some combinations of `metric_kind` and `value_type` might not be supported.
enum MetricDescriptorMetricKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  metricKindUnspecified("METRIC_KIND_UNSPECIFIED"),
  gauge("GAUGE"),
  delta("DELTA"),
  cumulative("CUMULATIVE");

  static MetricDescriptorMetricKind fromValue(String value) => switch (value) {
    "METRIC_KIND_UNSPECIFIED" => .metricKindUnspecified,
    "GAUGE" => .gauge,
    "DELTA" => .delta,
    "CUMULATIVE" => .cumulative,
    _ => throw ArgumentError(
      'Unknown MetricDescriptorMetricKind value: $value',
    ),
  };
}
