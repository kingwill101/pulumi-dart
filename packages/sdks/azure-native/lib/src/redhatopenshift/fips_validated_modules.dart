import 'package:pulumi/pulumi.dart' as pulumi;

/// If FIPS validated crypto modules are used
enum FipsValidatedModules(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static FipsValidatedModules fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown FipsValidatedModules value: $value'),
  };
}
