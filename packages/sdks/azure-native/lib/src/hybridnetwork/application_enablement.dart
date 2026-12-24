import 'package:pulumi/pulumi.dart' as pulumi;

/// The application enablement.
enum ApplicationEnablement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ApplicationEnablement fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ApplicationEnablement value: $value'),
  };
}
