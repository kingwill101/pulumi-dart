import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the server supports Microsoft Entra authentication.
enum MicrosoftEntraAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static MicrosoftEntraAuth fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown MicrosoftEntraAuth value: $value'),
  };
}
