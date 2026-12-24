import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of workbook. Choices are user and shared.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("user"),
  valueShared("shared");

  static Kind fromValue(String value) => switch (value) {
    "user" => .valueUser,
    "shared" => .valueShared,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
