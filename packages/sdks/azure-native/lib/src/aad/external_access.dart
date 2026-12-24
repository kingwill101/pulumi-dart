import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not Secure LDAP access over the internet is enabled or disabled.
enum ExternalAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ExternalAccess fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ExternalAccess value: $value'),
  };
}
