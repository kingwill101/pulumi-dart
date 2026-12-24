import 'package:pulumi/pulumi.dart' as pulumi;

/// Compression of the loaded JSON file.
enum JsonFileFormatCompression(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jsonCompressionUnspecified("JSON_COMPRESSION_UNSPECIFIED"),
  noCompression("NO_COMPRESSION"),
  gzip("GZIP");

  static JsonFileFormatCompression fromValue(String value) => switch (value) {
    "JSON_COMPRESSION_UNSPECIFIED" => .jsonCompressionUnspecified,
    "NO_COMPRESSION" => .noCompression,
    "GZIP" => .gzip,
    _ => throw ArgumentError('Unknown JsonFileFormatCompression value: $value'),
  };
}
