import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of developer portal in this API Management service.
enum DeveloperPortalStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DeveloperPortalStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DeveloperPortalStatus value: $value'),
  };
}
