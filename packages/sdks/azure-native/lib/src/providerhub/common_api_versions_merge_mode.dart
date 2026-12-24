import 'package:pulumi/pulumi.dart' as pulumi;

/// Common api versions merge mode.
enum CommonApiVersionsMergeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  merge("Merge"),
  overwrite("Overwrite");

  static CommonApiVersionsMergeMode fromValue(String value) => switch (value) {
    "Merge" => .merge,
    "Overwrite" => .overwrite,
    _ => throw ArgumentError(
      'Unknown CommonApiVersionsMergeMode value: $value',
    ),
  };
}
