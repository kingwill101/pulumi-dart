import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDataBox("DataBox"),
  valueDataBoxDisk("DataBoxDisk"),
  valueDataBoxHeavy("DataBoxHeavy"),
  valueDataBoxCustomerDisk("DataBoxCustomerDisk");

  static SkuName fromValue(String value) => switch (value) {
    "DataBox" => .valueDataBox,
    "DataBoxDisk" => .valueDataBoxDisk,
    "DataBoxHeavy" => .valueDataBoxHeavy,
    "DataBoxCustomerDisk" => .valueDataBoxCustomerDisk,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
