import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the archive to extract.
enum SoftwareRecipeStepExtractArchiveType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  archiveTypeUnspecified("ARCHIVE_TYPE_UNSPECIFIED"),
  tar("TAR"),
  tarGzip("TAR_GZIP"),
  tarBzip("TAR_BZIP"),
  tarLzma("TAR_LZMA"),
  tarXz("TAR_XZ"),
  zip("ZIP");

  static SoftwareRecipeStepExtractArchiveType fromValue(String value) =>
      switch (value) {
        "ARCHIVE_TYPE_UNSPECIFIED" => .archiveTypeUnspecified,
        "TAR" => .tar,
        "TAR_GZIP" => .tarGzip,
        "TAR_BZIP" => .tarBzip,
        "TAR_LZMA" => .tarLzma,
        "TAR_XZ" => .tarXz,
        "ZIP" => .zip,
        _ => throw ArgumentError(
          'Unknown SoftwareRecipeStepExtractArchiveType value: $value',
        ),
      };
}
