import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Format of the output data files, defaults to JSON.
enum GoogleCloudMlV1PredictionInputOutputDataFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataFormatUnspecified("DATA_FORMAT_UNSPECIFIED"),
  json("JSON"),
  text("TEXT"),
  tfRecord("TF_RECORD"),
  tfRecordGzip("TF_RECORD_GZIP"),
  csv("CSV");

  static GoogleCloudMlV1PredictionInputOutputDataFormat fromValue(
    String value,
  ) => switch (value) {
    "DATA_FORMAT_UNSPECIFIED" => .dataFormatUnspecified,
    "JSON" => .json,
    "TEXT" => .text,
    "TF_RECORD" => .tfRecord,
    "TF_RECORD_GZIP" => .tfRecordGzip,
    "CSV" => .csv,
    _ => throw ArgumentError(
      'Unknown GoogleCloudMlV1PredictionInputOutputDataFormat value: $value',
    ),
  };
}
