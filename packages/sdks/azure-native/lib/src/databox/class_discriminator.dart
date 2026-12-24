import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of job details.
enum ClassDiscriminator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDataBox("DataBox"),
  valueDataBoxDisk("DataBoxDisk"),
  valueDataBoxHeavy("DataBoxHeavy"),
  valueDataBoxCustomerDisk("DataBoxCustomerDisk");

  static ClassDiscriminator fromValue(String value) => switch (value) {
    "DataBox" => .valueDataBox,
    "DataBoxDisk" => .valueDataBoxDisk,
    "DataBoxHeavy" => .valueDataBoxHeavy,
    "DataBoxCustomerDisk" => .valueDataBoxCustomerDisk,
    _ => throw ArgumentError('Unknown ClassDiscriminator value: $value'),
  };
}
