import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of an application gateway SKU.
enum ApplicationGatewaySkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardSmall("Standard_Small"),
  valueStandardMedium("Standard_Medium"),
  valueStandardLarge("Standard_Large"),
  valueWAFMedium("WAF_Medium"),
  valueWAFLarge("WAF_Large"),
  valueStandardV2("Standard_v2"),
  valueWAFV2("WAF_v2"),
  valueBasic("Basic");

  static ApplicationGatewaySkuName fromValue(String value) => switch (value) {
    "Standard_Small" => .valueStandardSmall,
    "Standard_Medium" => .valueStandardMedium,
    "Standard_Large" => .valueStandardLarge,
    "WAF_Medium" => .valueWAFMedium,
    "WAF_Large" => .valueWAFLarge,
    "Standard_v2" => .valueStandardV2,
    "WAF_v2" => .valueWAFV2,
    "Basic" => .valueBasic,
    _ => throw ArgumentError('Unknown ApplicationGatewaySkuName value: $value'),
  };
}
