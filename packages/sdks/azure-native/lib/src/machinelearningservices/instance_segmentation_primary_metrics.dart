import 'package:pulumi/pulumi.dart' as pulumi;

/// Primary metrics for InstanceSegmentation tasks.
enum InstanceSegmentationPrimaryMetrics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  meanAveragePrecision("MeanAveragePrecision");

  static InstanceSegmentationPrimaryMetrics fromValue(String value) =>
      switch (value) {
        "MeanAveragePrecision" => .meanAveragePrecision,
        _ => throw ArgumentError(
          'Unknown InstanceSegmentationPrimaryMetrics value: $value',
        ),
      };
}
