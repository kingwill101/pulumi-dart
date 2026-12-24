import 'package:pulumi/pulumi.dart' as pulumi;

/// Allowed keyTypes pattern, string, binary. The key type used for matching, for example pattern tries to match the key to a glob-style pattern and string checks key is equal to value provided in keys.
enum StateStoreResourceKeyTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pattern("Pattern"),
  string_("String"),
  binary("Binary");

  static StateStoreResourceKeyTypes fromValue(String value) => switch (value) {
    "Pattern" => .pattern,
    "String" => .string_,
    "Binary" => .binary,
    _ => throw ArgumentError(
      'Unknown StateStoreResourceKeyTypes value: $value',
    ),
  };
}
