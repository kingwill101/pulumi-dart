import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the SKU.
enum ExpressRouteCircuitSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueBasic("Basic"),
  valueLocal("Local");

  static ExpressRouteCircuitSkuTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Basic" => .valueBasic,
    "Local" => .valueLocal,
    _ => throw ArgumentError(
      'Unknown ExpressRouteCircuitSkuTier value: $value',
    ),
  };
}
