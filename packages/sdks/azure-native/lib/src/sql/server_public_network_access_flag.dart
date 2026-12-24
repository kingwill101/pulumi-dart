import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not public endpoint access is allowed for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled' or 'SecuredByPerimeter'
enum ServerPublicNetworkAccessFlag(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueSecuredByPerimeter("SecuredByPerimeter");

  static ServerPublicNetworkAccessFlag fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        "SecuredByPerimeter" => .valueSecuredByPerimeter,
        _ => throw ArgumentError(
          'Unknown ServerPublicNetworkAccessFlag value: $value',
        ),
      };
}
