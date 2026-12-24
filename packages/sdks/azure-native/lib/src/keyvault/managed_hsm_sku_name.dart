import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of the managed HSM Pool
enum ManagedHsmSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardB1("Standard_B1"),
  valueCustomB32("Custom_B32"),
  valueCustomB6("Custom_B6"),
  valueCustomC42("Custom_C42"),
  valueCustomC10("Custom_C10");

  static ManagedHsmSkuName fromValue(String value) => switch (value) {
    "Standard_B1" => .valueStandardB1,
    "Custom_B32" => .valueCustomB32,
    "Custom_B6" => .valueCustomB6,
    "Custom_C42" => .valueCustomC42,
    "Custom_C10" => .valueCustomC10,
    _ => throw ArgumentError('Unknown ManagedHsmSkuName value: $value'),
  };
}
