import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2BigQueryOptionsSampleMethod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sampleMethodUnspecified("SAMPLE_METHOD_UNSPECIFIED"),
  top("TOP"),
  randomStart("RANDOM_START");

  static GooglePrivacyDlpV2BigQueryOptionsSampleMethod fromValue(
    String value,
  ) => switch (value) {
    "SAMPLE_METHOD_UNSPECIFIED" => .sampleMethodUnspecified,
    "TOP" => .top,
    "RANDOM_START" => .randomStart,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2BigQueryOptionsSampleMethod value: $value',
    ),
  };
}
