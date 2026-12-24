import 'package:pulumi/pulumi.dart' as pulumi;

/// This determines if traffic is allowed over public network. By default it is enabled.
enum PublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled"),
  securedByPerimeter("SecuredByPerimeter");

  static PublicNetworkAccess fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    "SecuredByPerimeter" => .securedByPerimeter,
    _ => throw ArgumentError('Unknown PublicNetworkAccess value: $value'),
  };
}
