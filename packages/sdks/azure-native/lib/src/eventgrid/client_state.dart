import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the client is enabled or not. Default value is Enabled.
enum ClientState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ClientState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ClientState value: $value'),
  };
}
