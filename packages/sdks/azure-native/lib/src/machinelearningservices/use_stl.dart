import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure STL Decomposition of the time-series target column.
enum UseStl(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  season("Season"),
  seasonTrend("SeasonTrend");

  static UseStl fromValue(String value) => switch (value) {
    "None" => .none,
    "Season" => .season,
    "SeasonTrend" => .seasonTrend,
    _ => throw ArgumentError('Unknown UseStl value: $value'),
  };
}
