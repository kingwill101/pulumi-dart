import 'package:pulumi/pulumi.dart' as pulumi;

/// The axis scale. By default, a linear scale is used.
enum AxisScale(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scaleUnspecified("SCALE_UNSPECIFIED"),
  linear("LINEAR"),
  log10("LOG10");

  static AxisScale fromValue(String value) => switch (value) {
    "SCALE_UNSPECIFIED" => .scaleUnspecified,
    "LINEAR" => .linear,
    "LOG10" => .log10,
    _ => throw ArgumentError('Unknown AxisScale value: $value'),
  };
}
