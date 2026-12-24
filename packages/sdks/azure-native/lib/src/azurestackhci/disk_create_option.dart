import 'package:pulumi/pulumi.dart' as pulumi;

/// This enumerates the possible sources of a disk's creation
enum DiskCreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  copy("Copy"),
  empty("Empty");

  static DiskCreateOption fromValue(String value) => switch (value) {
    "Copy" => .copy,
    "Empty" => .empty,
    _ => throw ArgumentError('Unknown DiskCreateOption value: $value'),
  };
}
