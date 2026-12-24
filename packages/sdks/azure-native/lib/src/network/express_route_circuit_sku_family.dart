import 'package:pulumi/pulumi.dart' as pulumi;

/// The family of the SKU.
enum ExpressRouteCircuitSkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnlimitedData("UnlimitedData"),
  valueMeteredData("MeteredData");

  static ExpressRouteCircuitSkuFamily fromValue(String value) =>
      switch (value) {
        "UnlimitedData" => .valueUnlimitedData,
        "MeteredData" => .valueMeteredData,
        _ => throw ArgumentError(
          'Unknown ExpressRouteCircuitSkuFamily value: $value',
        ),
      };
}
