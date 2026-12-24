import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The payload format.
enum ImportDataFileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  importJobFormatUnspecified("IMPORT_JOB_FORMAT_UNSPECIFIED"),
  importJobFormatRvtoolsXlsx("IMPORT_JOB_FORMAT_RVTOOLS_XLSX"),
  importJobFormatRvtoolsCsv("IMPORT_JOB_FORMAT_RVTOOLS_CSV"),
  importJobFormatExportedAwsCsv("IMPORT_JOB_FORMAT_EXPORTED_AWS_CSV"),
  importJobFormatExportedAzureCsv("IMPORT_JOB_FORMAT_EXPORTED_AZURE_CSV"),
  importJobFormatStratozoneCsv("IMPORT_JOB_FORMAT_STRATOZONE_CSV");

  static ImportDataFileFormat fromValue(String value) => switch (value) {
    "IMPORT_JOB_FORMAT_UNSPECIFIED" => .importJobFormatUnspecified,
    "IMPORT_JOB_FORMAT_RVTOOLS_XLSX" => .importJobFormatRvtoolsXlsx,
    "IMPORT_JOB_FORMAT_RVTOOLS_CSV" => .importJobFormatRvtoolsCsv,
    "IMPORT_JOB_FORMAT_EXPORTED_AWS_CSV" => .importJobFormatExportedAwsCsv,
    "IMPORT_JOB_FORMAT_EXPORTED_AZURE_CSV" => .importJobFormatExportedAzureCsv,
    "IMPORT_JOB_FORMAT_STRATOZONE_CSV" => .importJobFormatStratozoneCsv,
    _ => throw ArgumentError('Unknown ImportDataFileFormat value: $value'),
  };
}
