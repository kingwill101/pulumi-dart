import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the database
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReadWrite("ReadWrite"),
  valueReadOnlyFollowing("ReadOnlyFollowing");

  static Kind fromValue(String value) => switch (value) {
    "ReadWrite" => .valueReadWrite,
    "ReadOnlyFollowing" => .valueReadOnlyFollowing,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
