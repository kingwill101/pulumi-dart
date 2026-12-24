import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if public network access is enabled or not. This is only supported for servers that are not integrated into a virtual network which is owned and provided by customer when server is deployed.
enum ServerPublicNetworkAccessState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ServerPublicNetworkAccessState fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown ServerPublicNetworkAccessState value: $value',
        ),
      };
}
