import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines if existing data in the destination dataset is overwritten, appended to, or not written if the tables contain data. If a write_disposition is specified, the `force` parameter is ignored.
enum GoogleCloudHealthcareV1beta1FhirBigQueryDestinationWriteDisposition(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  writeDispositionUnspecified("WRITE_DISPOSITION_UNSPECIFIED"),
  writeEmpty("WRITE_EMPTY"),
  writeTruncate("WRITE_TRUNCATE"),
  writeAppend("WRITE_APPEND");

  static GoogleCloudHealthcareV1beta1FhirBigQueryDestinationWriteDisposition
  fromValue(String value) => switch (value) {
    "WRITE_DISPOSITION_UNSPECIFIED" => .writeDispositionUnspecified,
    "WRITE_EMPTY" => .writeEmpty,
    "WRITE_TRUNCATE" => .writeTruncate,
    "WRITE_APPEND" => .writeAppend,
    _ => throw ArgumentError(
      'Unknown GoogleCloudHealthcareV1beta1FhirBigQueryDestinationWriteDisposition value: $value',
    ),
  };
}
