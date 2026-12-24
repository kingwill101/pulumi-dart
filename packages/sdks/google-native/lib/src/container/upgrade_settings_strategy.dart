import 'package:pulumi/pulumi.dart' as pulumi;

/// Update strategy of the node pool.
enum UpgradeSettingsStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nodePoolUpdateStrategyUnspecified("NODE_POOL_UPDATE_STRATEGY_UNSPECIFIED"),
  blueGreen("BLUE_GREEN"),
  surge("SURGE");

  static UpgradeSettingsStrategy fromValue(String value) => switch (value) {
    "NODE_POOL_UPDATE_STRATEGY_UNSPECIFIED" =>
      .nodePoolUpdateStrategyUnspecified,
    "BLUE_GREEN" => .blueGreen,
    "SURGE" => .surge,
    _ => throw ArgumentError('Unknown UpgradeSettingsStrategy value: $value'),
  };
}
