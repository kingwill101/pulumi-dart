import 'package:pulumi/pulumi.dart' as pulumi;

/// Use to select the lifecycle stages of a Container App during which the Managed Identity should be available.
enum IdentitySettingsLifeCycle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInit("Init"),
  valueMain("Main"),
  valueNone("None"),
  valueAll("All");

  static IdentitySettingsLifeCycle fromValue(String value) => switch (value) {
    "Init" => .valueInit,
    "Main" => .valueMain,
    "None" => .valueNone,
    "All" => .valueAll,
    _ => throw ArgumentError('Unknown IdentitySettingsLifeCycle value: $value'),
  };
}
