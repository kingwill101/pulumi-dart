import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku of the storage associated with the resource
enum StorageSKU(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("standard"),
  valueBasic("basic");

  static StorageSKU fromValue(String value) => switch (value) {
    "standard" => .valueStandard,
    "basic" => .valueBasic,
    _ => throw ArgumentError('Unknown StorageSKU value: $value'),
  };
}
