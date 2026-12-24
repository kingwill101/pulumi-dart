import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the pricing tier.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardVerizon("Standard_Verizon"),
  premiumVerizon("Premium_Verizon"),
  customVerizon("Custom_Verizon"),
  standardAkamai("Standard_Akamai"),
  standardChinaCdn("Standard_ChinaCdn"),
  standardMicrosoft("Standard_Microsoft"),
  standardAzureFrontDoor("Standard_AzureFrontDoor"),
  premiumAzureFrontDoor("Premium_AzureFrontDoor"),
  standard955BandWidthChinaCdn("Standard_955BandWidth_ChinaCdn"),
  standardAvgBandWidthChinaCdn("Standard_AvgBandWidth_ChinaCdn"),
  standardPlusChinaCdn("StandardPlus_ChinaCdn"),
  standardPlus955BandWidthChinaCdn("StandardPlus_955BandWidth_ChinaCdn"),
  standardPlusAvgBandWidthChinaCdn("StandardPlus_AvgBandWidth_ChinaCdn");

  static SkuName fromValue(String value) => switch (value) {
    "Standard_Verizon" => .standardVerizon,
    "Premium_Verizon" => .premiumVerizon,
    "Custom_Verizon" => .customVerizon,
    "Standard_Akamai" => .standardAkamai,
    "Standard_ChinaCdn" => .standardChinaCdn,
    "Standard_Microsoft" => .standardMicrosoft,
    "Standard_AzureFrontDoor" => .standardAzureFrontDoor,
    "Premium_AzureFrontDoor" => .premiumAzureFrontDoor,
    "Standard_955BandWidth_ChinaCdn" => .standard955BandWidthChinaCdn,
    "Standard_AvgBandWidth_ChinaCdn" => .standardAvgBandWidthChinaCdn,
    "StandardPlus_ChinaCdn" => .standardPlusChinaCdn,
    "StandardPlus_955BandWidth_ChinaCdn" => .standardPlus955BandWidthChinaCdn,
    "StandardPlus_AvgBandWidth_ChinaCdn" => .standardPlusAvgBandWidthChinaCdn,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
