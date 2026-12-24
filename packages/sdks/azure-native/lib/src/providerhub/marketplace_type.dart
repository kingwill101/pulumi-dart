import 'package:pulumi/pulumi.dart' as pulumi;

/// The marketplace type.
enum MarketplaceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAddOn("AddOn"),
  valueBypass("Bypass"),
  valueStore("Store");

  static MarketplaceType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "AddOn" => .valueAddOn,
    "Bypass" => .valueBypass,
    "Store" => .valueStore,
    _ => throw ArgumentError('Unknown MarketplaceType value: $value'),
  };
}
