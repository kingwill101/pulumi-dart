import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of compression that the input uses. Required on PUT (CreateOrReplace) requests.
enum CompressionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueGZip("GZip"),
  valueDeflate("Deflate");

  static CompressionType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "GZip" => .valueGZip,
    "Deflate" => .valueDeflate,
    _ => throw ArgumentError('Unknown CompressionType value: $value'),
  };
}
