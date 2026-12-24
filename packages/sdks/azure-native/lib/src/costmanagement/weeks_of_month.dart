import 'package:pulumi/pulumi.dart' as pulumi;

/// Weeks of month.
enum WeeksOfMonth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirst("First"),
  valueSecond("Second"),
  valueThird("Third"),
  valueFourth("Fourth"),
  valueLast("Last");

  static WeeksOfMonth fromValue(String value) => switch (value) {
    "First" => .valueFirst,
    "Second" => .valueSecond,
    "Third" => .valueThird,
    "Fourth" => .valueFourth,
    "Last" => .valueLast,
    _ => throw ArgumentError('Unknown WeeksOfMonth value: $value'),
  };
}
