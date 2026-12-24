import 'package:pulumi/pulumi.dart' as pulumi;

enum MyEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  one("one"),
  two("two"),
  three("three");

  static MyEnum fromValue(String value) => switch (value) {
    "one" => .one,
    "two" => .two,
    "three" => .three,
    _ => throw ArgumentError('Unknown MyEnum value: $value'),
  };
}
