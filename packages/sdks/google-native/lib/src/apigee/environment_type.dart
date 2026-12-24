import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. EnvironmentType selected for the environment.
enum EnvironmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  environmentTypeUnspecified("ENVIRONMENT_TYPE_UNSPECIFIED"),
  base("BASE"),
  intermediate("INTERMEDIATE"),
  comprehensive("COMPREHENSIVE");

  static EnvironmentType fromValue(String value) => switch (value) {
    "ENVIRONMENT_TYPE_UNSPECIFIED" => .environmentTypeUnspecified,
    "BASE" => .base,
    "INTERMEDIATE" => .intermediate,
    "COMPREHENSIVE" => .comprehensive,
    _ => throw ArgumentError('Unknown EnvironmentType value: $value'),
  };
}
