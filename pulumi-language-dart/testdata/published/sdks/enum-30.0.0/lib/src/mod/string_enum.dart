import 'package:pulumi/pulumi.dart' as pulumi;

enum StringEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stringOne("one"),
  stringTwo("two");

  static StringEnum fromValue(String value) => switch (value) {
    "one" => .stringOne,
    "two" => .stringTwo,
    _ => throw ArgumentError('Unknown StringEnum value: $value'),
  };
}
