import 'package:pulumi/pulumi.dart' as pulumi;

enum WeekOfMonth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirst("First"),
  valueSecond("Second"),
  valueThird("Third"),
  valueFourth("Fourth"),
  valueLast("Last"),
  valueInvalid("Invalid");

  static WeekOfMonth fromValue(String value) => switch (value) {
    "First" => .valueFirst,
    "Second" => .valueSecond,
    "Third" => .valueThird,
    "Fourth" => .valueFourth,
    "Last" => .valueLast,
    "Invalid" => .valueInvalid,
    _ => throw ArgumentError('Unknown WeekOfMonth value: $value'),
  };
}
