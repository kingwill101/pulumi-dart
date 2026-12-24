import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the discovery scenario.
enum WebAppSitePropertiesDiscoveryScenario(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  migrate("Migrate"),
  dR("DR");

  static WebAppSitePropertiesDiscoveryScenario fromValue(String value) =>
      switch (value) {
        "Migrate" => .migrate,
        "DR" => .dR,
        _ => throw ArgumentError(
          'Unknown WebAppSitePropertiesDiscoveryScenario value: $value',
        ),
      };
}
