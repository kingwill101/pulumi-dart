import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow, disallow, or let network security perimeter configuration control public network access to the protected resource. Value is optional but if passed in, it must be 'Enabled', 'Disabled' or 'SecuredByPerimeter'.
enum PublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueSecuredByPerimeter("SecuredByPerimeter");

  static PublicNetworkAccess fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "SecuredByPerimeter" => .valueSecuredByPerimeter,
    _ => throw ArgumentError('Unknown PublicNetworkAccess value: $value'),
  };
}
