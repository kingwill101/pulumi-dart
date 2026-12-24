import 'package:pulumi/pulumi.dart' as pulumi;

/// rankingMethod is applied to a set of time series, and then the produced value for each individual time series is used to compare a given time series to others. These are methods that cannot be applied stream-by-stream, but rather require the full context of a request to evaluate time series.
enum StatisticalTimeSeriesFilterRankingMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  methodUnspecified("METHOD_UNSPECIFIED"),
  methodClusterOutlier("METHOD_CLUSTER_OUTLIER");

  static StatisticalTimeSeriesFilterRankingMethod fromValue(String value) =>
      switch (value) {
        "METHOD_UNSPECIFIED" => .methodUnspecified,
        "METHOD_CLUSTER_OUTLIER" => .methodClusterOutlier,
        _ => throw ArgumentError(
          'Unknown StatisticalTimeSeriesFilterRankingMethod value: $value',
        ),
      };
}
