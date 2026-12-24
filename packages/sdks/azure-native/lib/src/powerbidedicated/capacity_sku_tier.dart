import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the Azure pricing tier to which the SKU applies.
enum CapacitySkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pBIEAzure("PBIE_Azure"),
  premium("Premium"),
  autoPremiumHost("AutoPremiumHost");

  static CapacitySkuTier fromValue(String value) => switch (value) {
    "PBIE_Azure" => .pBIEAzure,
    "Premium" => .premium,
    "AutoPremiumHost" => .autoPremiumHost,
    _ => throw ArgumentError('Unknown CapacitySkuTier value: $value'),
  };
}
