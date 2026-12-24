import 'package:pulumi/pulumi.dart' as pulumi;

/// See https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_EnableMetricsCollection.html
enum MetricsGranularity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oneMinute("1Minute");

  static MetricsGranularity fromValue(String value) => switch (value) {
    "1Minute" => .oneMinute,
    _ => throw ArgumentError('Unknown MetricsGranularity value: $value'),
  };
}
