import 'package:pulumi/pulumi.dart' as pulumi;

/// Setting this to 'Enable' enables automatic shortfall invoicing when milestone commitment is not met.
enum EnablementMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  enabled("Enabled"),
  disabled("Disabled");

  static EnablementMode fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown EnablementMode value: $value'),
  };
}
