import 'package:pulumi/pulumi.dart' as pulumi;

/// The response code for block actions.
enum BlockResponseCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSERVFAIL("SERVFAIL");

  static BlockResponseCode fromValue(String value) => switch (value) {
    "SERVFAIL" => .valueSERVFAIL,
    _ => throw ArgumentError('Unknown BlockResponseCode value: $value'),
  };
}
