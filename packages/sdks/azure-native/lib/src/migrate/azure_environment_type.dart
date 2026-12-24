import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets environment type.
enum AzureEnvironmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  devTest("DevTest"),
  production("Production");

  static AzureEnvironmentType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "DevTest" => .devTest,
    "Production" => .production,
    _ => throw ArgumentError('Unknown AzureEnvironmentType value: $value'),
  };
}
