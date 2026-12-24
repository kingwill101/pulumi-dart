import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction for the current threshold. Direction is not allowed in a XyChart.
enum ThresholdDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  directionUnspecified("DIRECTION_UNSPECIFIED"),
  above("ABOVE"),
  below("BELOW");

  static ThresholdDirection fromValue(String value) => switch (value) {
    "DIRECTION_UNSPECIFIED" => .directionUnspecified,
    "ABOVE" => .above,
    "BELOW" => .below,
    _ => throw ArgumentError('Unknown ThresholdDirection value: $value'),
  };
}
