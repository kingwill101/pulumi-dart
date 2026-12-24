import 'package:pulumi/pulumi.dart' as pulumi;

/// The state color for this threshold. Color is not allowed in a XyChart.
enum ThresholdColor(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  colorUnspecified("COLOR_UNSPECIFIED"),
  yellow("YELLOW"),
  red("RED");

  static ThresholdColor fromValue(String value) => switch (value) {
    "COLOR_UNSPECIFIED" => .colorUnspecified,
    "YELLOW" => .yellow,
    "RED" => .red,
    _ => throw ArgumentError('Unknown ThresholdColor value: $value'),
  };
}
