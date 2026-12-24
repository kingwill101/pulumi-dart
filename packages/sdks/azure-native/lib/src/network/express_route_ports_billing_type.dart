import 'package:pulumi/pulumi.dart' as pulumi;

/// The billing type of the ExpressRoutePort resource.
enum ExpressRoutePortsBillingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMeteredData("MeteredData"),
  valueUnlimitedData("UnlimitedData");

  static ExpressRoutePortsBillingType fromValue(String value) =>
      switch (value) {
        "MeteredData" => .valueMeteredData,
        "UnlimitedData" => .valueUnlimitedData,
        _ => throw ArgumentError(
          'Unknown ExpressRoutePortsBillingType value: $value',
        ),
      };
}
