import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownPrometheusForwarderDataSourceStreams(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftPrometheusMetrics("Microsoft-PrometheusMetrics");

  static KnownPrometheusForwarderDataSourceStreams fromValue(String value) =>
      switch (value) {
        "Microsoft-PrometheusMetrics" => .valueMicrosoftPrometheusMetrics,
        _ => throw ArgumentError(
          'Unknown KnownPrometheusForwarderDataSourceStreams value: $value',
        ),
      };
}
