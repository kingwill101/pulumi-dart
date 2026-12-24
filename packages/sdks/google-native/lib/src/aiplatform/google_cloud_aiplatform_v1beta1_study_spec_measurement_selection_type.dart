import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe which measurement selection type will be used
enum GoogleCloudAiplatformV1beta1StudySpecMeasurementSelectionType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  measurementSelectionTypeUnspecified("MEASUREMENT_SELECTION_TYPE_UNSPECIFIED"),
  lastMeasurement("LAST_MEASUREMENT"),
  bestMeasurement("BEST_MEASUREMENT");

  static GoogleCloudAiplatformV1beta1StudySpecMeasurementSelectionType
  fromValue(String value) => switch (value) {
    "MEASUREMENT_SELECTION_TYPE_UNSPECIFIED" =>
      .measurementSelectionTypeUnspecified,
    "LAST_MEASUREMENT" => .lastMeasurement,
    "BEST_MEASUREMENT" => .bestMeasurement,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1StudySpecMeasurementSelectionType value: $value',
    ),
  };
}
