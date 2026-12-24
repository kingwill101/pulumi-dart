import 'package:pulumi/pulumi.dart' as pulumi;

/// The event hub messages compression type
enum Compression(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueGZip("GZip");

  static Compression fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "GZip" => .valueGZip,
    _ => throw ArgumentError('Unknown Compression value: $value'),
  };
}
