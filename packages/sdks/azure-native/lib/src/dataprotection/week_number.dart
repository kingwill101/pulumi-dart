import 'package:pulumi/pulumi.dart' as pulumi;

enum WeekNumber(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirst("First"),
  valueFourth("Fourth"),
  valueLast("Last"),
  valueSecond("Second"),
  valueThird("Third");

  static WeekNumber fromValue(String value) => switch (value) {
    "First" => .valueFirst,
    "Fourth" => .valueFourth,
    "Last" => .valueLast,
    "Second" => .valueSecond,
    "Third" => .valueThird,
    _ => throw ArgumentError('Unknown WeekNumber value: $value'),
  };
}
