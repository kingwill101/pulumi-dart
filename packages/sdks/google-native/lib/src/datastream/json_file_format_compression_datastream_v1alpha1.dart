import 'package:pulumi/pulumi.dart' as pulumi;

/// Compression of the loaded JSON file.
enum JsonFileFormatCompressionDatastreamV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  jsonCompressionUnspecified("JSON_COMPRESSION_UNSPECIFIED"),
  noCompression("NO_COMPRESSION"),
  gzip("GZIP");

  static JsonFileFormatCompressionDatastreamV1alpha1 fromValue(String value) =>
      switch (value) {
        "JSON_COMPRESSION_UNSPECIFIED" => .jsonCompressionUnspecified,
        "NO_COMPRESSION" => .noCompression,
        "GZIP" => .gzip,
        _ => throw ArgumentError(
          'Unknown JsonFileFormatCompressionDatastreamV1alpha1 value: $value',
        ),
      };
}
