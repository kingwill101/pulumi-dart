import 'package:pulumi/pulumi.dart' as pulumi;

enum StringEnumMod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stringOne("one"),
  stringTwo("two");

  static StringEnumMod fromValue(String value) => switch (value) {
    "one" => .stringOne,
    "two" => .stringTwo,
    _ => throw ArgumentError('Unknown StringEnumMod value: $value'),
  };
}
