import 'package:pulumi/pulumi.dart' as pulumi;

/// State of test endpoint auth.
enum TestEndpointAuthState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static TestEndpointAuthState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown TestEndpointAuthState value: $value'),
  };
}
