import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization scheme type.
enum BuiltInAuthorizationScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  organizationScope("OrganizationScope"),
  channels("Channels"),
  custom("Custom");

  static BuiltInAuthorizationScheme fromValue(String value) => switch (value) {
    "Default" => .default_,
    "OrganizationScope" => .organizationScope,
    "Channels" => .channels,
    "Custom" => .custom,
    _ => throw ArgumentError(
      'Unknown BuiltInAuthorizationScheme value: $value',
    ),
  };
}
