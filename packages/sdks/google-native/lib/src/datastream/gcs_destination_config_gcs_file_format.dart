import 'package:pulumi/pulumi.dart' as pulumi;

/// File format that data should be written in. Deprecated field (b/169501737) - use file_format instead.
enum GcsDestinationConfigGcsFileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gcsFileFormatUnspecified("GCS_FILE_FORMAT_UNSPECIFIED"),
  avro("AVRO");

  static GcsDestinationConfigGcsFileFormat fromValue(String value) =>
      switch (value) {
        "GCS_FILE_FORMAT_UNSPECIFIED" => .gcsFileFormatUnspecified,
        "AVRO" => .avro,
        _ => throw ArgumentError(
          'Unknown GcsDestinationConfigGcsFileFormat value: $value',
        ),
      };
}
