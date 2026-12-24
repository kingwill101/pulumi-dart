import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the measurement is an integer, a floating-point number, etc. Some combinations of `metric_kind` and `value_type` might not be supported.
enum MetricDescriptorValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTypeUnspecified("VALUE_TYPE_UNSPECIFIED"),
  bool_("BOOL"),
  int64("INT64"),
  double_("DOUBLE"),
  string_("STRING"),
  distribution("DISTRIBUTION"),
  money("MONEY");

  static MetricDescriptorValueType fromValue(String value) => switch (value) {
    "VALUE_TYPE_UNSPECIFIED" => .valueTypeUnspecified,
    "BOOL" => .bool_,
    "INT64" => .int64,
    "DOUBLE" => .double_,
    "STRING" => .string_,
    "DISTRIBUTION" => .distribution,
    "MONEY" => .money,
    _ => throw ArgumentError('Unknown MetricDescriptorValueType value: $value'),
  };
}
