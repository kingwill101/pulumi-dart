import 'package:pulumi/pulumi.dart' as pulumi;

/// Different kind of Local storage disk types supported by Azure VMs.
enum LocalStorageDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hDD("HDD"),
  sSD("SSD");

  static LocalStorageDiskType fromValue(String value) => switch (value) {
    "HDD" => .hDD,
    "SSD" => .sSD,
    _ => throw ArgumentError('Unknown LocalStorageDiskType value: $value'),
  };
}
