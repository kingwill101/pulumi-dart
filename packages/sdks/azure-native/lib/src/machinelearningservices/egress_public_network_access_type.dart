import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine whether PublicNetworkAccess is Enabled or Disabled for egress of a deployment.
enum EgressPublicNetworkAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EgressPublicNetworkAccessType fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown EgressPublicNetworkAccessType value: $value',
        ),
      };
}
