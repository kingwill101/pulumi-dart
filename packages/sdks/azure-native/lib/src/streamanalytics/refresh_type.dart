import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of data refresh option.
enum RefreshType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStatic("Static"),
  valueRefreshPeriodicallyWithFull("RefreshPeriodicallyWithFull"),
  valueRefreshPeriodicallyWithDelta("RefreshPeriodicallyWithDelta");

  static RefreshType fromValue(String value) => switch (value) {
    "Static" => .valueStatic,
    "RefreshPeriodicallyWithFull" => .valueRefreshPeriodicallyWithFull,
    "RefreshPeriodicallyWithDelta" => .valueRefreshPeriodicallyWithDelta,
    _ => throw ArgumentError('Unknown RefreshType value: $value'),
  };
}
