import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The format of the input data files.
enum GoogleCloudMlV1PredictionInputDataFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataFormatUnspecified("DATA_FORMAT_UNSPECIFIED"),
  json("JSON"),
  text("TEXT"),
  tfRecord("TF_RECORD"),
  tfRecordGzip("TF_RECORD_GZIP"),
  csv("CSV");

  static GoogleCloudMlV1PredictionInputDataFormat fromValue(String value) =>
      switch (value) {
        "DATA_FORMAT_UNSPECIFIED" => .dataFormatUnspecified,
        "JSON" => .json,
        "TEXT" => .text,
        "TF_RECORD" => .tfRecord,
        "TF_RECORD_GZIP" => .tfRecordGzip,
        "CSV" => .csv,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1PredictionInputDataFormat value: $value',
        ),
      };
}
