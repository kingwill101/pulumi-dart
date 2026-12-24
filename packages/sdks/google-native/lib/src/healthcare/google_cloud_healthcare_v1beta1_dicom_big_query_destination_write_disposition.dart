import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether the existing table in the destination is to be overwritten or appended to. If a write_disposition is specified, the `force` parameter is ignored.
enum GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  writeDispositionUnspecified("WRITE_DISPOSITION_UNSPECIFIED"),
  writeEmpty("WRITE_EMPTY"),
  writeTruncate("WRITE_TRUNCATE"),
  writeAppend("WRITE_APPEND");

  static GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition
  fromValue(String value) => switch (value) {
    "WRITE_DISPOSITION_UNSPECIFIED" => .writeDispositionUnspecified,
    "WRITE_EMPTY" => .writeEmpty,
    "WRITE_TRUNCATE" => .writeTruncate,
    "WRITE_APPEND" => .writeAppend,
    _ => throw ArgumentError(
      'Unknown GoogleCloudHealthcareV1beta1DicomBigQueryDestinationWriteDisposition value: $value',
    ),
  };
}
