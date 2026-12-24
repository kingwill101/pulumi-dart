import 'package:pulumi/pulumi.dart' as pulumi;

/// How to use the ranking to select time series that pass through the filter.
enum PickTimeSeriesFilterDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  directionUnspecified("DIRECTION_UNSPECIFIED"),
  top("TOP"),
  bottom("BOTTOM");

  static PickTimeSeriesFilterDirection fromValue(String value) =>
      switch (value) {
        "DIRECTION_UNSPECIFIED" => .directionUnspecified,
        "TOP" => .top,
        "BOTTOM" => .bottom,
        _ => throw ArgumentError(
          'Unknown PickTimeSeriesFilterDirection value: $value',
        ),
      };
}
