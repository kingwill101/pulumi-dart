import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name.
enum IntegrationServiceEnvironmentSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valuePremium("Premium"),
  valueDeveloper("Developer");

  static IntegrationServiceEnvironmentSkuName fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "Premium" => .valuePremium,
        "Developer" => .valueDeveloper,
        _ => throw ArgumentError(
          'Unknown IntegrationServiceEnvironmentSkuName value: $value',
        ),
      };
}
