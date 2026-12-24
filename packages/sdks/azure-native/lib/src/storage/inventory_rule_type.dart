import 'package:pulumi/pulumi.dart' as pulumi;

/// The valid value is Inventory
enum InventoryRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInventory("Inventory");

  static InventoryRuleType fromValue(String value) => switch (value) {
    "Inventory" => .valueInventory,
    _ => throw ArgumentError('Unknown InventoryRuleType value: $value'),
  };
}
