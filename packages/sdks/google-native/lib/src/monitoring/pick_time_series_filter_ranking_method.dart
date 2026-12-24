import 'package:pulumi/pulumi.dart' as pulumi;

/// ranking_method is applied to each time series independently to produce the value which will be used to compare the time series to other time series.
enum PickTimeSeriesFilterRankingMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  methodUnspecified("METHOD_UNSPECIFIED"),
  methodMean("METHOD_MEAN"),
  methodMax("METHOD_MAX"),
  methodMin("METHOD_MIN"),
  methodSum("METHOD_SUM"),
  methodLatest("METHOD_LATEST");

  static PickTimeSeriesFilterRankingMethod fromValue(String value) =>
      switch (value) {
        "METHOD_UNSPECIFIED" => .methodUnspecified,
        "METHOD_MEAN" => .methodMean,
        "METHOD_MAX" => .methodMax,
        "METHOD_MIN" => .methodMin,
        "METHOD_SUM" => .methodSum,
        "METHOD_LATEST" => .methodLatest,
        _ => throw ArgumentError(
          'Unknown PickTimeSeriesFilterRankingMethod value: $value',
        ),
      };
}
