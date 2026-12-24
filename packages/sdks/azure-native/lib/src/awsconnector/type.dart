import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of parameter.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("String"),
  stringList("StringList");

  static Type fromValue(String value) => switch (value) {
    "String" => .string_,
    "StringList" => .stringList,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
