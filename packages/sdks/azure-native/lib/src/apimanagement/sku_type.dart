import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the Sku.
enum SkuType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDeveloper("Developer"),
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueBasic("Basic"),
  valueConsumption("Consumption"),
  valueIsolated("Isolated"),
  valueBasicV2("BasicV2"),
  valueStandardV2("StandardV2");

  static SkuType fromValue(String value) => switch (value) {
    "Developer" => .valueDeveloper,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Basic" => .valueBasic,
    "Consumption" => .valueConsumption,
    "Isolated" => .valueIsolated,
    "BasicV2" => .valueBasicV2,
    "StandardV2" => .valueStandardV2,
    _ => throw ArgumentError('Unknown SkuType value: $value'),
  };
}
