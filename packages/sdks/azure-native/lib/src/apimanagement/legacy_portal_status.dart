import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of legacy portal in the API Management service.
enum LegacyPortalStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static LegacyPortalStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown LegacyPortalStatus value: $value'),
  };
}
