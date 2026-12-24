import 'package:pulumi/pulumi.dart' as pulumi;

/// The format in which instances are given, if not specified, assume it's JSONL format. Currently only JSONL format is supported.
enum GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceDataFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataFormatUnspecified("DATA_FORMAT_UNSPECIFIED"),
  jsonl("JSONL");

  static GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceDataFormat
  fromValue(String value) => switch (value) {
    "DATA_FORMAT_UNSPECIFIED" => .dataFormatUnspecified,
    "JSONL" => .jsonl,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceDataFormat value: $value',
    ),
  };
}
