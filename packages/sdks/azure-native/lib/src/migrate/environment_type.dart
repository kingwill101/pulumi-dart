import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets user configurable setting to display the environment type.
enum EnvironmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  production("Production"),
  unknown("Unknown"),
  devTest("DevTest");

  static EnvironmentType fromValue(String value) => switch (value) {
    "Production" => .production,
    "Unknown" => .unknown,
    "DevTest" => .devTest,
    _ => throw ArgumentError('Unknown EnvironmentType value: $value'),
  };
}
