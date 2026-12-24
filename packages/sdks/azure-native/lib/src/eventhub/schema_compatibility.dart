import 'package:pulumi/pulumi.dart' as pulumi;

enum SchemaCompatibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueBackward("Backward"),
  valueForward("Forward");

  static SchemaCompatibility fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Backward" => .valueBackward,
    "Forward" => .valueForward,
    _ => throw ArgumentError('Unknown SchemaCompatibility value: $value'),
  };
}
