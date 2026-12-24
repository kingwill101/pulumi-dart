import 'package:pulumi/pulumi.dart' as pulumi;

/// Primary metrics for Image ObjectDetection task.
enum ObjectDetectionPrimaryMetrics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  meanAveragePrecision("MeanAveragePrecision");

  static ObjectDetectionPrimaryMetrics fromValue(String value) =>
      switch (value) {
        "MeanAveragePrecision" => .meanAveragePrecision,
        _ => throw ArgumentError(
          'Unknown ObjectDetectionPrimaryMetrics value: $value',
        ),
      };
}
