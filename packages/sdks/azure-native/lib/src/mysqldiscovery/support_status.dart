import 'package:pulumi/pulumi.dart' as pulumi;

/// mysql version support status.
enum SupportStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOutOfSupport("OutOfSupport"),
  valueExtended("Extended"),
  valueMainstream("Mainstream");

  static SupportStatus fromValue(String value) => switch (value) {
    "OutOfSupport" => .valueOutOfSupport,
    "Extended" => .valueExtended,
    "Mainstream" => .valueMainstream,
    _ => throw ArgumentError('Unknown SupportStatus value: $value'),
  };
}
