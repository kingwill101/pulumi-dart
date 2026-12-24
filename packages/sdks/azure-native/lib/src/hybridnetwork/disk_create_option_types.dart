import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how the virtual machine should be created.
enum DiskCreateOptionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueEmpty("Empty");

  static DiskCreateOptionTypes fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Empty" => .valueEmpty,
    _ => throw ArgumentError('Unknown DiskCreateOptionTypes value: $value'),
  };
}
