import 'package:pulumi/pulumi.dart' as pulumi;

/// The network access type for operating on the resources in the Batch account.
enum PublicNetworkAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled"),
  securedByPerimeter("SecuredByPerimeter");

  static PublicNetworkAccessType fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    "SecuredByPerimeter" => .securedByPerimeter,
    _ => throw ArgumentError('Unknown PublicNetworkAccessType value: $value'),
  };
}
