import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameter defining how if AutoML should handle short time series.
enum ShortSeriesHandlingConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  auto("Auto"),
  pad("Pad"),
  drop("Drop");

  static ShortSeriesHandlingConfiguration fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Auto" => .auto,
        "Pad" => .pad,
        "Drop" => .drop,
        _ => throw ArgumentError(
          'Unknown ShortSeriesHandlingConfiguration value: $value',
        ),
      };
}
