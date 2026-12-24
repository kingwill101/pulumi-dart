import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownPerfCounterDataSourceStreams(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftPerf("Microsoft-Perf"),
  valueMicrosoftInsightsMetrics("Microsoft-InsightsMetrics");

  static KnownPerfCounterDataSourceStreams fromValue(String value) =>
      switch (value) {
        "Microsoft-Perf" => .valueMicrosoftPerf,
        "Microsoft-InsightsMetrics" => .valueMicrosoftInsightsMetrics,
        _ => throw ArgumentError(
          'Unknown KnownPerfCounterDataSourceStreams value: $value',
        ),
      };
}
