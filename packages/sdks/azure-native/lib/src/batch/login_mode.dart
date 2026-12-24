import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies login mode for the user. The default value is Interactive.
enum LoginMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  batch("Batch"),
  interactive("Interactive");

  static LoginMode fromValue(String value) => switch (value) {
    "Batch" => .batch,
    "Interactive" => .interactive,
    _ => throw ArgumentError('Unknown LoginMode value: $value'),
  };
}
