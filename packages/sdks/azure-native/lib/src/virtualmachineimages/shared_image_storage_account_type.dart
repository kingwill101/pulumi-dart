import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the storage account type to be used to store the image in this region. Omit to use the default (Standard_LRS).
enum SharedImageStorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardLRS("Standard_LRS"),
  valueStandardZRS("Standard_ZRS"),
  valuePremiumLRS("Premium_LRS");

  static SharedImageStorageAccountType fromValue(String value) =>
      switch (value) {
        "Standard_LRS" => .valueStandardLRS,
        "Standard_ZRS" => .valueStandardZRS,
        "Premium_LRS" => .valuePremiumLRS,
        _ => throw ArgumentError(
          'Unknown SharedImageStorageAccountType value: $value',
        ),
      };
}
