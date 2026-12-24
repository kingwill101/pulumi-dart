import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether a VM will get shutdown when it hasn't been connected to after a period of time.
enum EnableState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EnableState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EnableState value: $value'),
  };
}
