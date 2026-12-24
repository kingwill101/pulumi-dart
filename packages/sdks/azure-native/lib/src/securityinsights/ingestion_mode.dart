import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how to ingest the records in the file.
enum IngestionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIngestOnlyIfAllAreValid("IngestOnlyIfAllAreValid"),
  valueIngestAnyValidRecords("IngestAnyValidRecords"),
  valueUnspecified("Unspecified");

  static IngestionMode fromValue(String value) => switch (value) {
    "IngestOnlyIfAllAreValid" => .valueIngestOnlyIfAllAreValid,
    "IngestAnyValidRecords" => .valueIngestAnyValidRecords,
    "Unspecified" => .valueUnspecified,
    _ => throw ArgumentError('Unknown IngestionMode value: $value'),
  };
}
