import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Type of deployment scaling algorithm
enum ScaleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  targetUtilization("TargetUtilization");

  static ScaleType fromValue(String value) => switch (value) {
    "Default" => .default_,
    "TargetUtilization" => .targetUtilization,
    _ => throw ArgumentError('Unknown ScaleType value: $value'),
  };
}
