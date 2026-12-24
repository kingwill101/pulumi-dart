import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The payload format.
enum ImportDataFileFormatMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  importJobFormatUnspecified("IMPORT_JOB_FORMAT_UNSPECIFIED"),
  importJobFormatCmdb("IMPORT_JOB_FORMAT_CMDB"),
  importJobFormatRvtoolsXlsx("IMPORT_JOB_FORMAT_RVTOOLS_XLSX"),
  importJobFormatRvtoolsCsv("IMPORT_JOB_FORMAT_RVTOOLS_CSV"),
  importJobFormatExportedAwsCsv("IMPORT_JOB_FORMAT_EXPORTED_AWS_CSV"),
  importJobFormatExportedAzureCsv("IMPORT_JOB_FORMAT_EXPORTED_AZURE_CSV"),
  importJobFormatManualCsv("IMPORT_JOB_FORMAT_MANUAL_CSV");

  static ImportDataFileFormatMigrationcenterV1alpha1 fromValue(String value) =>
      switch (value) {
        "IMPORT_JOB_FORMAT_UNSPECIFIED" => .importJobFormatUnspecified,
        "IMPORT_JOB_FORMAT_CMDB" => .importJobFormatCmdb,
        "IMPORT_JOB_FORMAT_RVTOOLS_XLSX" => .importJobFormatRvtoolsXlsx,
        "IMPORT_JOB_FORMAT_RVTOOLS_CSV" => .importJobFormatRvtoolsCsv,
        "IMPORT_JOB_FORMAT_EXPORTED_AWS_CSV" => .importJobFormatExportedAwsCsv,
        "IMPORT_JOB_FORMAT_EXPORTED_AZURE_CSV" =>
          .importJobFormatExportedAzureCsv,
        "IMPORT_JOB_FORMAT_MANUAL_CSV" => .importJobFormatManualCsv,
        _ => throw ArgumentError(
          'Unknown ImportDataFileFormatMigrationcenterV1alpha1 value: $value',
        ),
      };
}
