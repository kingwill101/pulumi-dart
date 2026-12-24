import 'package:pulumi/pulumi.dart' as pulumi;

/// The chart mode.
enum ChartOptionsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  color("COLOR"),
  xRay("X_RAY"),
  stats("STATS");

  static ChartOptionsMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "COLOR" => .color,
    "X_RAY" => .xRay,
    "STATS" => .stats,
    _ => throw ArgumentError('Unknown ChartOptionsMode value: $value'),
  };
}
