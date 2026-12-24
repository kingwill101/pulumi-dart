import 'package:pulumi/pulumi.dart' as pulumi;

/// The week index. Specifies on which week of the month the dayOfWeek applies.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirst("First"),
  valueSecond("Second"),
  valueThird("Third"),
  valueFourth("Fourth"),
  valueLast("Last");

  static Type fromValue(String value) => switch (value) {
    "First" => .valueFirst,
    "Second" => .valueSecond,
    "Third" => .valueThird,
    "Fourth" => .valueFourth,
    "Last" => .valueLast,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
