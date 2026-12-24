import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact store backing resource network access type
enum BackingResourcePublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static BackingResourcePublicNetworkAccess fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown BackingResourcePublicNetworkAccess value: $value',
        ),
      };
}
