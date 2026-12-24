import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the strategy to be used when selecting the storage account type. Cannot be specified along with storageAccountType, but can be overridden per region by specifying targetRegions[].storageAccountType. This property is not updatable.
enum StorageAccountStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preferStandardZRS("PreferStandard_ZRS"),
  defaultStandardLRS("DefaultStandard_LRS");

  static StorageAccountStrategy fromValue(String value) => switch (value) {
    "PreferStandard_ZRS" => .preferStandardZRS,
    "DefaultStandard_LRS" => .defaultStandardLRS,
    _ => throw ArgumentError('Unknown StorageAccountStrategy value: $value'),
  };
}
