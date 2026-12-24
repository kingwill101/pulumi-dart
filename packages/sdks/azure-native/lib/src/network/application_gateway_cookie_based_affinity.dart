import 'package:pulumi/pulumi.dart' as pulumi;

/// Cookie based affinity.
enum ApplicationGatewayCookieBasedAffinity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ApplicationGatewayCookieBasedAffinity fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayCookieBasedAffinity value: $value',
        ),
      };
}
