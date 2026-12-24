import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration to set whether network access from public internet to the endpoints are allowed.
enum KnownPublicNetworkAccessOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueSecuredByPerimeter("SecuredByPerimeter");

  static KnownPublicNetworkAccessOptions fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        "SecuredByPerimeter" => .valueSecuredByPerimeter,
        _ => throw ArgumentError(
          'Unknown KnownPublicNetworkAccessOptions value: $value',
        ),
      };
}
