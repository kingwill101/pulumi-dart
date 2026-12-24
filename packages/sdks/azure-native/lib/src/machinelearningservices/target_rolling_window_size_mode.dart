import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] TargetRollingWindowSiz detection mode.
enum TargetRollingWindowSizeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("Auto"),
  custom("Custom");

  static TargetRollingWindowSizeMode fromValue(String value) => switch (value) {
    "Auto" => .auto,
    "Custom" => .custom,
    _ => throw ArgumentError(
      'Unknown TargetRollingWindowSizeMode value: $value',
    ),
  };
}
