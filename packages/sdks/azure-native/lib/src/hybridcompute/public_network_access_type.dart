import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether machines associated with the private link scope can also use public Azure Arc service endpoints.
enum PublicNetworkAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueSecuredByPerimeter("SecuredByPerimeter");

  static PublicNetworkAccessType fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "SecuredByPerimeter" => .valueSecuredByPerimeter,
    _ => throw ArgumentError('Unknown PublicNetworkAccessType value: $value'),
  };
}
