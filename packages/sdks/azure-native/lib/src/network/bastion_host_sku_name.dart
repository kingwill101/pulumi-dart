import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the sku of this Bastion Host.
enum BastionHostSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valueDeveloper("Developer"),
  valuePremium("Premium");

  static BastionHostSkuName fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Developer" => .valueDeveloper,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown BastionHostSkuName value: $value'),
  };
}
