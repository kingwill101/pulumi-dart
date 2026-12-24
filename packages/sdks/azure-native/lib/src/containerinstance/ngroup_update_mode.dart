import 'package:pulumi/pulumi.dart' as pulumi;

enum NGroupUpdateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manual("Manual"),
  rolling("Rolling");

  static NGroupUpdateMode fromValue(String value) => switch (value) {
    "Manual" => .manual,
    "Rolling" => .rolling,
    _ => throw ArgumentError('Unknown NGroupUpdateMode value: $value'),
  };
}
