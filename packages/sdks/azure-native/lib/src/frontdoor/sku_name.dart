import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the pricing tier.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  classicAzureFrontDoor("Classic_AzureFrontDoor"),
  standardAzureFrontDoor("Standard_AzureFrontDoor"),
  premiumAzureFrontDoor("Premium_AzureFrontDoor");

  static SkuName fromValue(String value) => switch (value) {
    "Classic_AzureFrontDoor" => .classicAzureFrontDoor,
    "Standard_AzureFrontDoor" => .standardAzureFrontDoor,
    "Premium_AzureFrontDoor" => .premiumAzureFrontDoor,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
