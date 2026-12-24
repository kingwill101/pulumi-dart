import 'package:pulumi/pulumi.dart' as pulumi;

/// Update strategy of the node pool.
enum UpgradeSettingsStrategyContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nodePoolUpdateStrategyUnspecified("NODE_POOL_UPDATE_STRATEGY_UNSPECIFIED"),
  blueGreen("BLUE_GREEN"),
  surge("SURGE");

  static UpgradeSettingsStrategyContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "NODE_POOL_UPDATE_STRATEGY_UNSPECIFIED" =>
          .nodePoolUpdateStrategyUnspecified,
        "BLUE_GREEN" => .blueGreen,
        "SURGE" => .surge,
        _ => throw ArgumentError(
          'Unknown UpgradeSettingsStrategyContainerV1beta1 value: $value',
        ),
      };
}
