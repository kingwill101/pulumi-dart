import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The compression type associated with the stored data. If unspecified, the data is uncompressed.
enum GoogleCloudDataplexV1StorageFormatCompressionFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  compressionFormatUnspecified("COMPRESSION_FORMAT_UNSPECIFIED"),
  gzip("GZIP"),
  bzip2("BZIP2");

  static GoogleCloudDataplexV1StorageFormatCompressionFormat fromValue(
    String value,
  ) => switch (value) {
    "COMPRESSION_FORMAT_UNSPECIFIED" => .compressionFormatUnspecified,
    "GZIP" => .gzip,
    "BZIP2" => .bzip2,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDataplexV1StorageFormatCompressionFormat value: $value',
    ),
  };
}
